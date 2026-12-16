@include('layouts.haut')

<div class="container mt-4">

    <h2 class="mb-4">Liste des filières</h2>
    @if(session('success'))
    <div class="alert alert-success">{{ session('success') }}</div>
@endif

@if(trim(auth()->user()->role) === 'Administrateur')
    <a href="{{ route('filieres.create') }}" class="btn btn-primary mb-3">Ajouter une filière</a>
@endif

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
                        @if(trim(auth()->user()->role) === 'Administrateur')
                        <a href="{{ route('filieres.edit', $filiere) }}" class="btn btn-sm btn-warning">Modifier</a>
                        <form action="{{ route('filieres.destroy', $filiere) }}" method="POST" class="d-inline"
                        onsubmit="return confirm('Supprimer cette filière ?')">
                   @csrf
                  @method('DELETE')
        <button class="btn btn-sm btn-danger">Supprimer</button>
    </form>
@endif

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

