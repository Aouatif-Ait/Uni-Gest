@include('layouts.haut')

<div class="container-fluid py-4">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold text-primary">
                <i class="bi bi-journal-text"></i>
                Consultation des examens
            </h2>
            <p class="text-muted mb-0">
                Liste des examens programmés pour vos modules.
            </p>
        </div>
    </div>
    <br>
    {{-- Nombre d'examens --}}
    <div class="card shadow-sm border-0 mb-4">
        <div class="card-body d-flex align-items-center">
            <div class="me-3 text-primary">
                <i class="bi bi-file-earmark-text fs-1"></i>
            </div>
            <div>
                <h6 class="text-muted mb-1">Total des examens</h6>
                <h3 class="fw-bold mb-0">{{ $examens->count() }}</h3>
            </div>
        </div>
    </div>
    <br>
    {{-- Tableau des examens --}}
    <div class="card shadow-sm border-0">
        <div class="card-header bg-white py-3">
            <h5 class="mb-0 fw-bold">
                Liste des examens
            </h5>
        </div>

        <div class="card-body">

            @if($examens->isEmpty())

                <div class="text-center py-5">
                    <i class="bi bi-calendar-x text-muted"
                       style="font-size: 3rem;"></i>

                    <h5 class="mt-3 text-muted">
                        Aucun examen disponible
                    </h5>

                    <p class="text-muted mb-0">
                        Aucun examen n'est actuellement programmé
                        pour vos modules.
                    </p>
                </div>

            @else

                <div class="table-responsive">
                    <table class="table table-hover align-middle text-center">

                        <thead class="table-light">
                            <tr>
                                <th>#</th>
                                <th>Module</th>
                                <th>Semestre</th>
                                <th>Année universitaire</th>
                                <th>Session</th>
                                <th>Date</th>
                                <th>Heure début</th>
                                <th>Heure fin</th>
                                <th>Statut</th>
                            </tr>
                        </thead>

                        <tbody>
                            @foreach($examens as $index => $examen)
                                <tr>
                                    <td>{{ $index + 1 }}</td>

                                    <td class="text-start">
                                        <strong>{{ $examen->code_mdl }}</strong>
                                        <br>
                                        <small class="text-muted">
                                            {{ $examen->intitule }}
                                        </small>
                                    </td>

                                    <td>{{ $examen->semestre }}</td>

                                    <td>{{ $examen->annee }}</td>

                                    <td>
                                        {{ $examen->type_session }}
                                    </td>

                                    <td>
                                        {{ \Carbon\Carbon::parse($examen->date_exam)->format('d/m/Y') }}
                                    </td>

                                    <td>{{ $examen->heure_debut }}</td>

                                    <td>{{ $examen->heure_fin }}</td>

                                    <td>
                                        @if($examen->statut == 'Programmé')
                                            <span class="badge bg-primary">
                                                Programmé
                                            </span>
                                        @elseif($examen->statut == 'Terminé')
                                            <span class="badge bg-success">
                                                Terminé
                                            </span>
                                        @else
                                            <span class="badge bg-secondary">
                                                {{ $examen->statut }}
                                            </span>
                                        @endif
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>

                    </table>
                </div>

            @endif

        </div>
    </div>

</div>
