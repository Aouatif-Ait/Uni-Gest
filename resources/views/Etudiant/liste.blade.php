@include('layouts.haut')

<div class="container mt-4">
    <h2 class="mb-4">Liste des étudiants</h2>

    {{-- Formulaire de filtrage --}}
    <div class="card shadow-sm mb-4">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0">Filtrer les étudiants</h5>
        </div>

        <div class="card-body">
            <form action="{{ url('/etudiants') }}" method="GET">
                <div class="row">

                    {{-- Année universitaire --}}
                    <div class="col-md-5 mb-3">
                        <label for="IDANNEE" class="form-label">
                            Année universitaire
                        </label>
                        <select name="IDANNEE" id="IDANNEE"
                                class="form-select champ-recherche" required>
                            <option value="">Choisir une année</option>
                            @foreach($annees as $annee)
                                <option value="{{ $annee->IDANNEE }}"
                                    {{ request('IDANNEE') == $annee->IDANNEE ? 'selected' : '' }}>
                                    {{ $annee->libelle }}
                                </option>
                            @endforeach
                        </select>
                    </div>
                    <br>
                    {{-- Filière --}}
                    <div class="col-md-5 mb-3">
                        <label for="IDFILIERE" class="form-label">
                            Filière
                        </label>
                        <select name="IDFILIERE" id="IDFILIERE"
                                class="form-select champ-recherche" required>
                            <option value="">Choisir une filière</option>
                            @foreach($filieres as $filiere)
                                <option value="{{ $filiere->IDFILIERE }}"
                                    {{ request('IDFILIERE') == $filiere->IDFILIERE ? 'selected' : '' }}>
                                    {{ $filiere->nom }}
                                    ({{ $filiere->cycle->libelle }})
                                </option>
                            @endforeach
                        </select>
                    </div>
                    <br>
                    {{-- Bouton --}}
                    <div class="col-md-2 mb-3 d-flex align-items-end">
                        <button type="submit" class="btn-cours btn-consulter">
                            <i class="fas fa-search"></i> Afficher
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>

    {{-- Résultat --}}
    @if(request()->filled('IDANNEE') && request()->filled('IDFILIERE'))

        @php
            $anneeSelectionnee = $annees->firstWhere('IDANNEE', request('IDANNEE'));
            $filiereSelectionnee = $filieres->firstWhere('IDFILIERE', request('IDFILIERE'));
        @endphp

        <div class="card shadow-sm mb-4">
            <div class="card-header bg-primary text-white">
                <h5 class="mb-0">
                    Liste des étudiants
                </h5>
            </div>
            <div class="card-body">
                <p>
                    <strong>Année universitaire :</strong>
                    {{ $anneeSelectionnee->libelle }}
                </p>
                <p>
                    <strong>Filière :</strong>
                    {{ $filiereSelectionnee->nom }}
                </p>
                @if($etudiants->isNotEmpty())
                    <div class="table-responsive">
                        <table class="table table-bordered table-hover">
                            <thead class="table-light">
                                <tr>
                                    <th>CNE</th>
                                    <th>Nom</th>
                                    <th>Prénom</th>
                                    <th>Email</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($etudiants as $inscription)
                                    <tr>
                                        <td> {{ $inscription->etudiant->cne }}</td>
                                        <td> {{ $inscription->etudiant->utilisateur->nom }} </td>
                                        <td> {{ $inscription->etudiant->utilisateur->prenom }} </td>
                                        <td> {{ $inscription->etudiant->utilisateur->email }} </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                        <p class="text-muted">
                            Nombre d'étudiants : {{ $etudiants->count() }}
                        </p>
                    </div>
                @else
                    <div class="alert alert-info">
                        Aucun étudiant trouvé pour cette année universitaire
                        et cette filière.
                    </div>
                @endif
            </div>
        </div>
    @else
    <br>
        <div class="alert alert-info">
            Veuillez choisir une année universitaire et une filière
            pour afficher la liste des étudiants.
        </div>

    @endif
</div>
