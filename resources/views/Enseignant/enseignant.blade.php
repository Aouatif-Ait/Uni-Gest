
{{-- resources/views/Enseignant/enseignant.blade.php --}}

@include('layouts.haut', [
    'titre' => 'UniGest — Espace Enseignant'
])

<div class="enseignant-dashboard">

    {{-- BIENVENUE --}}
    <section class="welcome">
        <h1>Bienvenue sur votre espace Enseignant</h1>
        <p>
            Gérez vos modules, vos étudiants, vos notes et vos supports de cours.
        </p>
    </section>

{{-- DEUX COLONNES : STATISTIQUES + ACCÈS RAPIDES --}}
<div class="dashboard-columns">

    {{-- COLONNE GAUCHE : STATISTIQUES PRINCIPALES --}}
    <div class="dashboard-stats-column">

        {{-- STATISTIQUES PRINCIPALES --}}
        <section class="grid stats" aria-label="Chiffres clés">

            {{-- Garde ici exactement ton @foreach actuel --}}
            @foreach ([
                [
                    'label' => 'Modules affectés',
                    'value' => $stats['modules'] ?? 0,
                    'class' => 'stat--modules',
                    'icon' => 'M2 3h8a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z M22 3h-8a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h9z'
                ],
                [
                    'label' => 'Examens',
                    'value' => $stats['examens'] ?? 0,
                    'class' => 'stat--examens',
                    'icon' => 'M8 2h8v4H8z M6 4H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6a2 2 0 0 0-2-2h-1 M8 13h8 M8 17h5'
                ],
                [
                    'label' => 'Notes saisies',
                    'value' => $stats['notes'] ?? 0,
                    'class' => 'stat--notes',
                    'icon' => 'M8 4H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6a2 2 0 0 0-2-2h-3 M8 2h8v4H8z M8 13h8 M8 17h5'
                ],
                [
                    'label' => 'PFE encadrés',
                    'value' => $stats['pfe'] ?? 0,
                    'class' => 'stat--pfe',
                    'icon' => 'M12 3l9 5-9 5-9-5 9-5z M3 12l9 5 9-5 M3 16l9 5 9-5'
                ],
            ] as $stat)

                <article class="stat {{ $stat['class'] }}">
                    <div>
                        <span>{{ $stat['label'] }}</span>
                        <strong>
                            {{ number_format($stat['value'], 0, ',', ' ') }}
                        </strong>
                    </div>

                    <span class="ico">
                        <svg viewBox="0 0 24 24">
                            <path d="{{ $stat['icon'] }}"/>
                        </svg>
                    </span>
                </article>

            @endforeach

        </section>

    </div>


    {{-- COLONNE DROITE : ACCÈS RAPIDES --}}
    <div class="dashboard-quick-column">

        {{-- ACCÈS RAPIDES --}}
        <section class="card quick-access-card">

            {{-- Garde ici exactement ton code Accès rapides --}}
            <div class="card-head">
                <h2>Accès rapides</h2>
            </div>

            {{-- TON UL ET SES 4 LI EXISTANTS --}}
            <ul class="list">

            {{-- MODULES --}}
            <li>

                <span class="tile">
                    <svg viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.8"
                         stroke-linecap="round"
                         stroke-linejoin="round">

                        <path d="M12 7v14"/>
                        <path d="M3 18V5a2 2 0 0 1 2-2h4a3 3 0 0 1 3 3 3 3 0 0 1 3-3h4a2 2 0 0 1 2 2v13"/>
                        <path d="M3 18a2 2 0 0 1 2-2h4a3 3 0 0 1 3 3 3 3 0 0 1 3-3h4a2 2 0 0 1 2 2"/>

                    </svg>
                </span>

                <div class="txt">
                    <b>
                        <a href="{{ route('Enseignant.modules') }}">
                            Mes modules
                        </a>
                    </b>

                    <small>Consulter mes modules</small>
                </div>

            </li>


            {{-- GESTION DES NOTES --}}
            <li>

                <span class="tile">
                    <svg viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.8"
                         stroke-linecap="round"
                         stroke-linejoin="round">

                        <path d="M8 4H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6a2 2 0 0 0-2-2h-3"/>
                        <path d="M8 2h8v4H8z"/>
                        <path d="m8 13 2 2 5-5"/>
                        <path d="M8 18h8"/>

                    </svg>
                </span>

                <div class="txt">
                    <b>
                        <a href="{{ route('Enseignant.gestionNotes') }}">
                            Gestion des notes
                        </a>
                    </b>

                    <small>Saisir et modifier les notes</small>
                </div>

            </li>


            {{-- ÉTUDIANTS --}}
            <li>

                <span class="tile">
                    <svg viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.8"
                         stroke-linecap="round"
                         stroke-linejoin="round">

                        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                        <circle cx="9" cy="7" r="4"/>
                        <path d="M22 21v-2a4 4 0 0 0-3-3.87"/>
                        <path d="M16 3.13a4 4 0 0 1 0 7.75"/>

                    </svg>
                </span>

                <div class="txt">
                    <b>
                        <a href="{{ route('Enseignant.Filieresmodules') }}">
                            Mes étudiants
                        </a>
                    </b>

                    <small>Consulter les étudiants</small>
                </div>

            </li>


            {{-- SUPPORTS DE COURS --}}
            <li>

                <span class="tile">
                    <svg viewBox="0 0 24 24"
                         fill="none"
                         stroke="currentColor"
                         stroke-width="1.8"
                         stroke-linecap="round"
                         stroke-linejoin="round">

                        <path d="M3 7a2 2 0 0 1 2-2h5l2 2h7a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>
                        <path d="M3 10h18"/>

                    </svg>
                </span>

                <div class="txt">
                    <b>
                        <a href="{{ url('/enseignant/cours') }}">
                            Supports de cours
                        </a>
                    </b>

                    <small>Déposer des documents</small>
                </div>

            </li>

        </ul>

    </section>
</div>

</div>

    {{-- DEUXIÈME LIGNE : GRAPHIQUES --}}
    <section class="enseignant-row equal">

        {{-- ÉVOLUTION DES COURS --}}
        <div class="card">

            <div class="card-head">
                <h2>Évolution des cours déposés</h2>
            </div>

            <div class="chart-container">
                <canvas id="evolutionCours"></canvas>
            </div>

        </div>


        {{-- NOTES PAR EXAMEN --}}
        <div class="card">

            <div class="card-head">
                <h2>Notes saisies par examen</h2>
            </div>

            <div class="chart-container">
                <canvas id="notesParExamen"></canvas>
            </div>

        </div>

    </section>

    {{-- PREMIÈRE LIGNE : COURS ET PFE --}}
    <section class="enseignant-row">

        {{-- MES COURS --}}
        <div class="card">

            <div class="card-head">
                <h2>Mes cours</h2>

                <a href="{{ url('/enseignant/cours') }}" class="link">
                    Voir tout
                </a>
            </div>

            <div class="table-wrap">

                <table>
                    <thead>
                        <tr>
                            <th>Titre du cours</th>
                            <th>Type</th>
                            <th>Date de publication</th>
                            <th>Document</th>
                        </tr>
                    </thead>

                    <tbody>

                        @forelse ($cours5 as $c)

                            <tr>
                                <td>
                                    <b>{{ $c->titre }}</b>
                                </td>

                                <td>
                                    {{ $c->type_cours }}
                                </td>

                                <td>
                                    {{ $c->date_pub ?? 'Non définie' }}
                                </td>

                                <td>
                                    @if ($c->chemin_fichier)
                                        <span>Document disponible</span>
                                    @else
                                        <span>Aucun document</span>
                                    @endif
                                </td>
                            </tr>

                        @empty

                            <tr>
                                <td colspan="4">
                                    Aucun cours trouvé.
                                </td>
                            </tr>

                        @endforelse

                    </tbody>
                </table>

            </div>

        </div>


        {{-- MES PFE ENCADRÉS --}}
        <div class="card">

            <div class="card-head">
                <h2>Mes PFE encadrés</h2>
            </div>

            <div class="table-wrap">

                <table>
                    <thead>
                        <tr>
                            <th>ID PFE</th>
                            <th>Sujet PFE</th>
                            <th>Date Affectation</th>
                        </tr>
                    </thead>

                    <tbody>

                        @forelse ($pfes as $pfe)

                            <tr>
                                <td>
                                    {{ $pfe->IDPFE }}
                                </td>

                                <td>
                                    {{ $pfe->sujet->titre ?? 'Sujet non défini' }}
                                </td>

                                <td>
                                    {{ $pfe->date_affec ?? 'Non définie' }}
                                </td>
                            </tr>

                        @empty

                            <tr>
                                <td colspan="3">
                                    Aucun PFE encadré pour le moment.
                                </td>
                            </tr>

                        @endforelse

                    </tbody>
                </table>

            </div>

        </div>

    </section>


    





    {{-- QUATRIÈME LIGNE : ÉTUDIANTS ENCADRÉS --}}
    <section class="card students-card">

        <div class="card-head">

            <h2>Mes étudiants encadrés</h2>

            <span>
                {{ $etudiants->count() }} étudiant(s)
            </span>

        </div>

        <div class="table-wrap">

            <table>

                <thead>
                    <tr>
                        <th>Nom complet</th>
                        <th>CNE</th>
                        <th>Filière</th>
                        <th>Année universitaire</th>
                        <th>Sujet PFE</th>
                    </tr>
                </thead>

                <tbody>

                    @forelse ($etudiants as $e)

                        <tr>

                            {{-- NOM COMPLET --}}
                            <td>
                                <b>
                                    {{ trim(($e->utilisateur->nom ?? '') . ' ' . ($e->utilisateur->prenom ?? '')) }}
                                </b>
                            </td>

                            {{-- CNE --}}
                            <td>
                                {{ $e->cne }}
                            </td>

                            {{-- FILIÈRES --}}
                            <td>
                                @forelse ($e->inscriptions as $inscription)

                                    <div>
                                        {{ $inscription->filiere->nom ?? 'Non définie' }}
                                    </div>

                                @empty

                                    Non inscrite

                                @endforelse
                            </td>

                            {{-- ANNÉES UNIVERSITAIRES --}}
                            <td>
                                @forelse ($e->inscriptions as $inscription)

                                    <div>
                                        {{ $inscription->annee->libelle ?? 'Non définie' }}
                                    </div>

                                @empty

                                    Non définie

                                @endforelse
                            </td>

                            {{-- SUJET PFE --}}
                            <td>
                                {{ $e->pfe->sujet->titre ?? 'Aucun sujet' }}
                            </td>

                        </tr>

                    @empty

                        <tr>
                            <td colspan="5">
                                Aucun étudiant encadré pour le moment.
                            </td>
                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

    </section>

</div>


{{-- SCRIPTS DES GRAPHIQUES --}}
@push('scripts')

<script>
document.addEventListener('DOMContentLoaded', function () {

    // Vérifier la disponibilité de Chart.js
    if (typeof Chart === 'undefined') {
        console.error('Chart.js n’est pas chargé.');
        return;
    }

    // Palette de couleurs
    const couleurs = {
        bordeaux: '#8B1E3F',
        orange: '#E85D04',
        rouge: '#C1121F',
        orangeClair: '#F4A261'
    };


    // =====================================
    // GRAPHIQUE : ÉVOLUTION DES COURS
    // =====================================

    const evolution = @json($evolutionCours);

    const canvasEvolution = document.getElementById('evolutionCours');

    if (canvasEvolution) {

        new Chart(canvasEvolution, {

            type: 'line',

            data: {
                labels: evolution.map(item => item.mois),

                datasets: [{
                    label: 'Cours déposés',

                    data: evolution.map(item => Number(item.total)),

                    borderColor: couleurs.bordeaux,

                    backgroundColor: 'rgba(139, 30, 63, 0.12)',

                    fill: true,

                    tension: 0.35,

                    borderWidth: 3,

                    pointRadius: 4,

                    pointBackgroundColor: couleurs.bordeaux
                }]
            },

            options: {

                responsive: true,

                maintainAspectRatio: false,

                plugins: {
                    legend: {
                        display: true
                    }
                },

                scales: {
                    y: {
                        beginAtZero: true,

                        ticks: {
                            precision: 0
                        }
                    }
                }

            }

        });

    }


    // =====================================
    // GRAPHIQUE : NOTES PAR EXAMEN
    // =====================================

    const examens = @json($notesParExamen);

    const canvasExamens = document.getElementById('notesParExamen');

    if (canvasExamens) {

        new Chart(canvasExamens, {

            type: 'bar',

            data: {

                labels: examens.map(item =>
                    item.intitule + ' (' + item.type_session + ')'
                ),

                datasets: [{
                    label: 'Notes saisies',

                    data: examens.map(item => Number(item.total)),

                    backgroundColor: [
                        couleurs.bordeaux,
                        couleurs.orange,
                        couleurs.rouge,
                        couleurs.orangeClair
                    ],

                    borderRadius: 6
                }]

            },

            options: {

                responsive: true,

                maintainAspectRatio: false,

                plugins: {
                    legend: {
                        display: false
                    }
                },

                scales: {
                    y: {
                        beginAtZero: true,

                        ticks: {
                            precision: 0
                        }
                    },

                    x: {
                        ticks: {
                            autoSkip: false
                        }
                    }
                }

            }

        });

    }

});
</script>

@endpush


{{-- FOOTER ET FERMETURE DU LAYOUT --}}
@include('layouts.bas')
