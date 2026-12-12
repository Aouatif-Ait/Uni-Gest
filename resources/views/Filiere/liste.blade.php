@include('layouts.haut')

<div class="container mt-4">

    <h2 class="mb-4">Liste des filières</h2>

    @forelse($cycles as $cycle)
        <br>
        <div class="card mb-4 shadow-sm">

            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">
                    Cycle : {{ $cycle->libelle }}
                </h4>
            </div>
            <br>
            <div class="card-body">

                @forelse($cycle->filiere as $filiere)

                    <div class="border rounded p-3 mb-3">

                        <h5 class="text-primary mb-2">
                            {{ $filiere->nom }}
                        </h5>

                    </div>

                @empty

                    <p class="text-muted">
                        Aucune filière pour ce cycle.
                    </p>

                @endforelse

            </div>
        </div>

    @empty

        <div class="alert alert-info">
            Aucune filière trouvée.
        </div>

    @endforelse

</div>

