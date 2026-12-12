@include('layouts.haut')

<div class="container mt-4">

    <h2 class="mb-4">Liste des enseignants</h2>

    @forelse($cycles as $idCycle => $enseignantsCycle)

        <div class="card mb-4 shadow-sm">

            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">
                    Cycle : {{ $enseignantsCycle->first()->cycle->libelle }}
                </h4>
            </div>

            <div class="card-body">

                <div class="table-responsive">

                    <table class="table table-bordered table-hover">
                    <br>
                        <thead class="table-light">
                            <tr>
                                <th>Nom</th>
                                <th>Prénom</th>
                                <th>Email</th>
                                <th>Spécialité</th>
                                <th>Grade</th>
                            </tr>
                        </thead>

                        <tbody>
                            @foreach($enseignantsCycle as $ensgcycle)

                                <tr>
                                    <td>
                                        {{ $ensgcycle->enseignant->utilisateur->nom }}
                                    </td>

                                    <td>
                                        {{ $ensgcycle->enseignant->utilisateur->prenom }}
                                    </td>

                                    <td>
                                        {{ $ensgcycle->enseignant->utilisateur->email }}
                                    </td>

                                    <td>
                                        {{ $ensgcycle->enseignant->specialite }}
                                    </td>

                                    <td>
                                        {{ $ensgcycle->enseignant->grade }}
                                    </td>
                                </tr>

                            @endforeach
                        </tbody>

                    </table>

                </div>

            </div>
        </div>

    @empty

        <div class="alert alert-info">
            Aucun enseignant trouvé.
        </div>

    @endforelse

</div>

