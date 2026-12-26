@include('layouts.haut', [
    'titre' => 'UniGest — Mon relevé de notes'
])

<div class="container mt-4 mb-5">

    <h2 class="mb-4">Mon relevé de notes</h2>

    {{-- Informations de l'étudiant --}}
    <div class="card mb-4">
        <div class="card-body">
            <h5>Informations de l'étudiant</h5>

            <p><strong>CNE :</strong> {{ $etudiant->cne }}</p>
            <p><strong>Nom :</strong> {{ $etudiant->utilisateur->nom }}</p>
            <p><strong>Prénom :</strong> {{ $etudiant->utilisateur->prenom }}</p>
        </div>
    </div>

    @if(count($releves) === 0)

        <div class="alert alert-info">
            Aucune inscription universitaire trouvée.
        </div>

    @else

        {{-- Parcourir toutes les années universitaires --}}
        @foreach($releves as $releve)
<br>
                <div class="card-body">
                    
                    @php
                        $donnees = $releve['donnees'];
                    @endphp

                    @if($donnees['message'])

                        <div class="alert alert-warning">
                            {{ $donnees['message'] }}
                        </div>

                    @elseif(count($donnees['resultats']) > 0)

                        {{-- Informations des filières --}}
                        @foreach($donnees['resultats'] as $resultat)

                            <div class="card mb-4">

                                <h4 class="mb-0">
                                    Année universitaire :
                                    {{ $releve['annee']->libelle }}
                                </h4>
                                <div class="card-header">
                                    <h5 class="mb-0">
                                        Filière :
                                        {{ $resultat['filiere']->nom }}
                                        ({{ $resultat['filiere']->code }})
                                    </h5>
                                </div>

                                <div class="card-body">

                                    {{-- Semestres --}}
                                    @foreach($resultat['semestres'] as $item)

                                        <h5 class="mt-3 mb-3">
                                            Semestre
                                            {{ $item['semestre']->libelle }}
                                        </h5>

                                        <div class="table-responsive">

                                            <table class="table table-bordered table-striped table-moyennes">

                                                <thead>
                                                    <tr>
                                                        <th>Code Module</th>
                                                        <th>Intitulé du module</th>
                                                        <th>Note Normale /20</th>
                                                        <th>Note Rattrapage /20</th>
                                                        <th>Note Retenue /20</th>
                                                        <th>Statut</th>
                                                    </tr>
                                                </thead>
    
                                                <tbody>

                                                    @forelse($item['modules'] as $module)

                                                        <tr>
                                                            <td>{{ $module->code_mdl }}</td>

                                                            <td>
                                                                {{ $module->intitule }}
                                                            </td>

                                                            <td>
                                                                @if($module->note_normale !== null)
                                                                    {{ number_format($module->note_normale, 2) }}/20
                                                                @else
                                                                    <span class="text-muted">Non saisie</span>
                                                                @endif
                                                            </td>

                                                            <td>
                                                                @if($module->note_rattrapage !== null)
                                                                    {{ number_format($module->note_rattrapage, 2) }}/20
                                                                @else
                                                                    <span class="text-muted">Non saisie</span>
                                                                @endif
                                                            </td>

                                                            <td>
                                                                @if($module->note_retenue !== null)
                                                                    <strong>
                                                                        {{ number_format($module->note_retenue, 2) }}/20
                                                                    </strong>
                                                                @else
                                                                    <span class="text-muted">Non saisie</span>
                                                                @endif
                                                            </td>

                                                            <td>
                                                                @if($module->statut === 'Validé')
                                                                    <span class="badge bg-success">Validé</span>

                                                                @elseif($module->statut === 'Validé par compensation')
                                                                    <span class="badge bg-info">Validé par compensation</span>

                                                                @elseif($module->statut === 'Non validé')
                                                                    <span class="badge bg-danger">Non validé</span>

                                                                @else
                                                                    <span class="badge bg-secondary">En attente</span>
                                                                @endif
                                                            </td>
                                                        </tr>

                                                    @empty

                                                        <tr>
                                                            <td colspan="6" class="text-center">
                                                                Aucun module trouvé.
                                                            </td>
                                                        </tr>

                                                    @endforelse

                                                </tbody>

                                            </table>

                                        </div>

                                        {{-- Moyenne du semestre --}}
                                        <div class="text-end mb-4">

                                            <strong>Moyenne du semestre :</strong>

                                            @if($item['moyenne'] !== null)

                                                <span class="badge bg-success">
                                                    {{ number_format($item['moyenne'], 2) }}/20
                                                </span>

                                            @else

                                                <span class="badge bg-warning text-dark">
                                                    En attente de saisie
                                                </span>

                                            @endif

                                        </div>

                                        <hr>

                                    @endforeach
                                    <br>
                                    {{-- Moyennes annuelles --}}
                                    <h5 class="mt-4 mb-3">
                                        Moyennes par année d'étude
                                    </h5>

                                    @foreach($resultat['moyennesAnnees'] as $numeroAnnee => $moyenne)

                                        <div class="card mt-3 border-primary">

                                            <div class="card-body text-center">

                                                <h5>
                                                    Moyenne de l'année {{ $numeroAnnee }}
                                                </h5>

                                                @if($moyenne !== null)

                                                    <h3 class="text-primary">
                                                        {{ number_format($moyenne, 2) }}/20
                                                    </h3>

                                                @else

                                                    <span class="badge bg-warning text-dark">
                                                        En attente de saisie
                                                    </span>

                                                @endif

                                            </div>

                                        </div>

                                    @endforeach
                                    <br>
                                    {{-- Moyenne générale --}}
                                    <div class="card mt-4">

                                        <div class="card-header">
                                            <h5 class="mb-0">
                                                Moyenne générale du cursus
                                            </h5>
                                        </div>

                                        <div class="card-body text-center">

                                            <p>
                                                <strong>Cycle :</strong>
                                                {{ $resultat['filiere']->cycle }}
                                            </p>

                                            <p>
                                                <strong>Durée :</strong>
                                                {{ $resultat['filiere']->duree }} ans
                                            </p>

                                            @if($resultat['moyenneGenerale'] !== null)

                                                <h3 class="text-success">
                                                    {{ number_format($resultat['moyenneGenerale'], 2) }}/20
                                                </h3>

                                            @else

                                                <span class="badge bg-warning text-dark">
                                                    En attente de validation des notes de toutes les années.
                                                </span>

                                            @endif

                                        </div>

                                    </div>

                                </div>
                            </div>

                        @endforeach

                    @endif

                </div>


        @endforeach

    @endif

</div>

@include('layouts.bas')
