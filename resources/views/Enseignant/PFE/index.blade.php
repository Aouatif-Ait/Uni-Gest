
@include('layouts.haut', [
    'titre' => 'UniGest — Gestion des sujets PFE'
])

<section class="welcome">
    <h1>Gestion des sujets PFE</h1>
    <p>Proposez et gérez les sujets de projets de fin d'études.</p>
</section>
<br>
<div class="card shadow-sm border-0 mt-4">
    <div class="card-header bg-white d-flex justify-content-between align-items-center">
        <h5 class="mb-0">Liste des sujets PFE</h5>
        <br>
        <a href="{{ route('Enseignant.PFE.sujets.create') }}"
           class="btn btn-primary">
            <i class="bi bi-plus-circle"></i>
            + Ajouter un sujet
        </a>
    </div>
    <br>
    <div class="card-body">

        @if(session('success'))
    <div class="alert alert-success">
        <i class="bi bi-check-circle-fill me-2"></i>
        <span style="color: green;">
            {{ session('success') }}
        </span>
    </div>
@endif

        @if(session('erreur'))
            <div class="alert alert-danger">
                {{ session('erreur') }}
            </div>
        @endif

        @if($sujets->isEmpty())
            <div class="text-center py-5">
                <i class="bi bi-folder2-open fs-1 text-secondary"></i>
                <h5 class="mt-3">Aucun sujet disponible</h5>
                <p class="text-muted">
                    Vous n'avez pas encore proposé de sujet PFE.
                </p>
            </div>
        @else

            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>#</th>
                            <th>Titre</th>
                            <th>Description</th>
                            <th>Année universitaire</th>
                            <th>Statut</th>
                            <th class="text-center">Actions</th>
                        </tr>
                    </thead>

                    <tbody>
                        @foreach($sujets as $sujet)
                            <tr>
                                <td>{{ $loop->iteration }}</td>

                                <td>
                                    <strong>{{ $sujet->titre }}</strong>
                                </td>

                                <td>
                                    {{ Str::limit($sujet->description_spfe, 70) }}
                                </td>

                                <td>
                                    {{ $sujet->anneeuniv->libelle ?? '—' }}
                                </td>

                                <td>
                                    @if($sujet->statut === 'propose')
                                        <span class="badge bg-primary">
                                            Proposé
                                        </span>
                                    @else
                                        <span class="badge bg-success">
                                            Affecté
                                        </span>
                                    @endif
                                </td>
                                <td class="text-center">
                                    <div class="d-flex justify-content-center align-items-center gap-2">

                                        {{-- Modifier --}}
                                        <a href="{{ route('Enseignant.PFE.sujets.edit', $sujet->IDSUJET) }}"
                                        class="btn btn-sm btn-primary"
                                        title="Modifier">
                                            <i class="bi bi-pencil-square"></i>
                                            Modifier
                                        </a>

                                        {{-- Supprimer --}}
                                        @if(!$sujet->pfes()->exists())
                                            <form action="{{ route('Enseignant.PFE.sujets.destroy', $sujet->IDSUJET) }}"
                                                method="POST"
                                                class="d-inline"
                                                onsubmit="return confirm('Voulez-vous vraiment supprimer ce sujet ?')">

                                                @csrf
                                                @method('DELETE')

                                                <button type="submit"
                                                        class="btn btn-sm btn-danger"
                                                        title="Supprimer">
                                                    <i class="bi bi-trash"></i>
                                                    Supprimer
                                                </button>
                                            </form>
                                        @endif

                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>

        @endif
    </div>
</div>

