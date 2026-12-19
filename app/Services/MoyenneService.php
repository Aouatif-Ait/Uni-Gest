<?php

namespace App\Services;

use Illuminate\Support\Facades\DB;


class MoyenneService{
    
    // Rechercher un étudiant par son CNE
    public function rechercherEtudiant($cne){
        return DB::table('Etudiant as ET')
            ->join('Utilisateur as U', 'ET.IDUSER', '=', 'U.IDUSER')
            ->where('ET.cne', $cne)
            ->select(
                'ET.IDETUD',
                'ET.cne',
                'U.nom',
                'U.prenom'
            )
            ->first();
    }

    // Récupérer les inscriptions de l'étudiant pour une année universitaire
    public function recupererInscriptions($idEtudiant, $idAnnee){
        return DB::table('Inscription as I')
            ->join('Filiere as F', 'I.IDFILIERE', '=', 'F.IDFILIERE')
            ->join('Cycle as C', 'F.IDCYCLE', '=', 'C.IDCYCLE')
            ->where('I.IDETUD', $idEtudiant)
            ->where('I.IDANNEE', $idAnnee)
            ->select(
                'F.IDFILIERE',
                'F.nom',
                'F.code',
                'F.IDCYCLE',
                'C.libelle as cycle',
                'C.duree'
            )
            ->get();
    }

    // Récupérer les modules et leurs notes pour un semestre et une année universitaire.
    public function chargerModules($idSemestre, $idAnnee, $idEtudiant){
        return DB::table('Module as M')
            // Examen de la session Normale
            ->leftJoin('Examen as EN', function ($join) use ($idSemestre, $idAnnee) {
                $join->on('M.IDMODULE', '=', 'EN.IDMODULE')
                    ->whereIn('EN.IDSX', function ($query) use ($idSemestre, $idAnnee) {
                        $query->select('IDSX')
                            ->from('Sessionexamen')
                            ->where('IDSEMESTRE', $idSemestre)
                            ->where('IDANNEE', $idAnnee)
                            ->where('type_session', 'Normale');
                    });
            })
            // Note Normale
            ->leftJoin('NoteEtudiant as NEN', function ($join) use ($idEtudiant) {
                $join->on('NEN.IDEXAMEN', '=', 'EN.IDEXAMEN')
                    ->where('NEN.IDETUD', $idEtudiant);
            })
            ->leftJoin('Note as NN', 'NEN.IDNOTE', '=', 'NN.IDNOTE')
            // Examen de la session Rattrapage
            ->leftJoin('Examen as ER', function ($join) use ($idSemestre, $idAnnee) {
                $join->on('M.IDMODULE', '=', 'ER.IDMODULE')
                    ->whereIn('ER.IDSX', function ($query) use ($idSemestre, $idAnnee) {
                        $query->select('IDSX')
                            ->from('Sessionexamen')
                            ->where('IDSEMESTRE', $idSemestre)
                            ->where('IDANNEE', $idAnnee)
                            ->where('type_session', 'Rattrapage');
                    });
            })
            // Note Rattrapage
            ->leftJoin('NoteEtudiant as NER', function ($join) use ($idEtudiant) {
                $join->on('NER.IDEXAMEN', '=', 'ER.IDEXAMEN')
                    ->where('NER.IDETUD', $idEtudiant);
            })
            ->leftJoin('Note as NR', 'NER.IDNOTE', '=', 'NR.IDNOTE')
            ->where('M.IDSEMESTRE', $idSemestre)
            ->select(
                'M.IDMODULE',
                'M.code_mdl',
                'M.intitule',
                'NN.valeur as note_normale',
                'NR.valeur as note_rattrapage'
            )
            ->selectRaw(' CASE
                            WHEN NN.valeur IS NULL THEN NR.valeur
                            WHEN NR.valeur IS NULL THEN NN.valeur
                            ELSE GREATEST(NN.valeur, NR.valeur)
                        END as note_retenue ')
            ->orderBy('M.code_mdl')
            ->get();
    }

    // Calculer la moyenne d'un semestre
    public function calculerMoyenneSemestre($modules){
        if ($modules->isEmpty() || $modules->contains(function ($module) {
            return $module->note_retenue === null;
        })) {
            return null;
        }
        return round($modules->avg('note_retenue'), 2);
    }

    // Déterminer le statut de chaque module
    public function determinerStatutModules($modules, $moyenneSemestre){
        
        return $modules->map(function ($module) use ($moyenneSemestre) {

            if ($module->note_retenue === null) {
                $module->statut = 'En attente';
            }
            elseif ($module->note_retenue >= 10) {
                $module->statut = 'Validé';
            }
            elseif ($module->note_retenue < 5) {
                $module->statut = 'Non validé';
            }
            elseif ($moyenneSemestre === null) {
                $module->statut = 'En attente';
            }
            elseif ($moyenneSemestre >= 10) {
                $module->statut = 'Validé par compensation';
            }
            else {
                $module->statut = 'Non validé';
            }
            return $module;
        });
    }

    // Calculer les moyennes annuelles à partir des moyennes semestrielles
    public function calculerMoyennesAnnuelles($moyennesParAnnee){
        $moyennesAnnees = [];

        foreach ($moyennesParAnnee as $numeroAnnee => $moyennes) {

            $moyenneAnnee = count($moyennes) === 2
                && !in_array(null, $moyennes, true)
                ? round(array_sum($moyennes) / 2, 2)
                : null;

            $moyennesAnnees[$numeroAnnee] = $moyenneAnnee;
        }
        return $moyennesAnnees;
    }

    // Calculer la moyenne générale du cursus
    public function calculerMoyenneGenerale($moyennesAnneesCursus, $duree){
        return count($moyennesAnneesCursus) === $duree
            && !in_array(null, $moyennesAnneesCursus, true)
                ? round(array_sum($moyennesAnneesCursus) / $duree, 2)
                : null;
    }

    // Calculer les moyennes annuelles de tout le cursus
    public function calculerMoyennesCursus( $idEtudiant, $idFiliere, $duree, $semestres ){
        // Récupérer les inscriptions chronologiquement
        $inscriptionsCursus = DB::table('Inscription as I')
            ->join('Anneeuniv as A', 'I.IDANNEE', '=', 'A.IDANNEE')
            ->where('I.IDETUD', $idEtudiant)
            ->where('I.IDFILIERE', $idFiliere)
            ->orderBy('A.date_debut')
            ->get();

        $moyennesAnneesCursus = [];

        for ($anneeEtude = 1; $anneeEtude <= $duree; $anneeEtude++) {
            $inscriptionCursus = $inscriptionsCursus->get($anneeEtude - 1);
            $moyennesDeuxSemestres = [];

            for ( $numeroSemestre = (2 * $anneeEtude) - 1;
                  $numeroSemestre <= (2 * $anneeEtude);
                  $numeroSemestre++ ) {

                $libelleRecherche = 'S' . $numeroSemestre;

                $semestreCursus = $semestres->first(
                    fn($s) => strtoupper(trim($s->libelle)) === $libelleRecherche );

                if (!$inscriptionCursus || !$semestreCursus) {
                    $moyennesDeuxSemestres[] = null;
                    continue; }

                $modulesCursus = $this->chargerModules(
                    $semestreCursus->IDSEMESTRE,
                    $inscriptionCursus->IDANNEE,
                    $idEtudiant );

                $moyenneSemestreCursus = $this->calculerMoyenneSemestre(
                    $modulesCursus );

                $moyennesDeuxSemestres[] = $moyenneSemestreCursus;
            }

            $moyennesAnneesCursus[$anneeEtude] =
                $this->calculerMoyennesAnnuelles([
                    $anneeEtude => $moyennesDeuxSemestres ])[$anneeEtude];
        }

        $moyenneGenerale = $this->calculerMoyenneGenerale(
            $moyennesAnneesCursus,
            $duree );

        return [
            'moyennesAnneesCursus' => $moyennesAnneesCursus,
            'moyenneGenerale' => $moyenneGenerale,
        ];
    }

    // Calculer les résultats d'une filière pour un étudiant
    public function calculerResultatsFiliere($inscription, $idEtudiant, $idAnnee){
        // Récupérer les semestres de la filière
        $semestres = DB::table('Semestre')
            ->where('IDFILIERE', $inscription->IDFILIERE)
            ->orderBy('libelle')
            ->get();

        $semestresResultats = [];
        $moyennesParAnnee = [];

        // Initialiser les années d'étude
        for ($i = 1; $i <= $inscription->duree; $i++) {
            $moyennesParAnnee[$i] = []; }

        foreach ($semestres as $semestre) {

            // Récupérer les modules et leurs notes
            $modules = $this->chargerModules(
                $semestre->IDSEMESTRE,
                $idAnnee,
                $idEtudiant );

            // Calculer la moyenne du semestre
            $moyenneSemestre = $this->calculerMoyenneSemestre($modules);

            $toutesNotesSaisies = $moyenneSemestre !== null;

            // Déterminer le statut de chaque module
            $modules = $this->determinerStatutModules(
                $modules,
                $moyenneSemestre );

            // Identifier l'année d'étude à partir du semestre
            if (preg_match('/^S([0-9]+)$/i', trim($semestre->libelle), $matches)) {

                $numeroSemestre = (int) $matches[1];
                $numeroAnnee = (int) ceil($numeroSemestre / 2);

                if (isset($moyennesParAnnee[$numeroAnnee])) {
                    $moyennesParAnnee[$numeroAnnee][] = $moyenneSemestre;
                }
            }

            $semestresResultats[] = [
                'semestre' => $semestre,
                'modules' => $modules,
                'moyenne' => $moyenneSemestre,
                'complet' => $toutesNotesSaisies,
            ];
        }

        // Calculer les moyennes annuelles de l'année sélectionnée
        $moyennesAnnees = $this->calculerMoyennesAnnuelles(
            $moyennesParAnnee );

        // Calculer les moyennes de tout le cursus
        $resultatCursus = $this->calculerMoyennesCursus(
            $idEtudiant,
            $inscription->IDFILIERE,
            $inscription->duree,
            $semestres
        );

        return [
            'filiere' => $inscription,
            'semestres' => $semestresResultats,
            'moyennesAnnees' => $moyennesAnnees,
            'moyennesAnneesCursus' => $resultatCursus['moyennesAnneesCursus'],
            'moyenneGenerale' => $resultatCursus['moyenneGenerale'],
        ];
    }

    // Rechercher un étudiant et calculer ses moyennes
    public function rechercherMoyennes($cne, $idAnnee){
        // Rechercher l'étudiant
        $etudiant = $this->rechercherEtudiant($cne);

        $resultats = [];
        $inscriptions = collect();
        $message = null;

        if (!$etudiant) {
            $message = 'Aucun étudiant trouvé avec ce CNE.';
        } else {

            // Récupérer les inscriptions de l'année choisie
            $inscriptions = $this->recupererInscriptions(
                $etudiant->IDETUD,
                $idAnnee );

            if ($inscriptions->isEmpty()) {
                $message = "Cet étudiant n'est pas inscrit pendant cette année universitaire.";
            }

            // Calculer les résultats de chaque filière
            foreach ($inscriptions as $inscription) {

                $resultats[] = $this->calculerResultatsFiliere(
                    $inscription,
                    $etudiant->IDETUD,
                    $idAnnee
                );
            }
        }
        return [
            'etudiant' => $etudiant,
            'inscriptions' => $inscriptions,
            'resultats' => $resultats,
            'message' => $message,
        ];
    }
}