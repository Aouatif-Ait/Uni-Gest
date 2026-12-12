@include('layouts.haut')

<div class="container mt-4">

    <h2 class="mb-4">Liste des étudiants</h2>

    <p class="text-muted">
        Année universitaire : {{ $annee->libelle }}
    </p>

    @foreach($cycles as $idCycle => $filieres)

        <div class="card mb-4 shadow-sm">

            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">
                    Cycle : {{ $filieres->first()->first()->filiere->cycle->libelle }}
                </h4>
            </div>
           
            <div class="card-body">

                @foreach($filieres as $idFiliere => $inscriptions)
                    <br>
                    <h5 class="text-primary mb-3">
                        Filière :
                        {{ $inscriptions->first()->filiere->nom }}
                    </h5>
                    
                    <div class="table-responsive mb-4">

                        <table class="table table-bordered table-hover">
                            <br>
                            <thead class="table-light">
                                <tr>
                                    <th>CNE</th>
                                    <th>Nom</th>
                                    <th>Prénom</th>
                                    <th>Email</th>
                                </tr>
                            </thead>

                            <tbody>
                                @foreach($inscriptions as $inscription)

                                    <tr>
                                        <td>{{ $inscription->etudiant->cne }}</td>

                                        <td>
                                            {{ $inscription->etudiant->utilisateur->nom }}
                                        </td>

                                        <td>
                                            {{ $inscription->etudiant->utilisateur->prenom }}
                                        </td>

                                        <td>
                                            {{ $inscription->etudiant->utilisateur->email }}
                                        </td>
                                    </tr>

                                @endforeach
                            </tbody>
                        </table>
                    </div>
                @endforeach
            </div>
        </div>
    @endforeach
</div>