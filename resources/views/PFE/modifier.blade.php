
@include('layouts.haut', [
    'titre' => 'UniGest — Modifier un sujet PFE'
])

<section class="welcome">
    <h1>Modifier un sujet PFE</h1>
    <p>Modifiez les informations de votre sujet de projet de fin d'études.</p>
</section>

<div class="card shadow-sm border-0 mt-4">

    <div class="card-header bg-white">
        <h5 class="mb-0">Informations du sujet</h5>
    </div>

    <div class="card-body">

        @if(session('erreur'))
            <div class="alert alert-danger">
                {{ session('erreur') }}
            </div>
        @endif

        <form action="{{ route('Enseignant.PFE.sujets.update', $sujet->IDSUJET) }}"
              method="POST">

            @csrf
            @method('PUT')
            <br>
            {{-- Titre --}}
            <div class="mb-3">
                <label for="titre" class="form-label">
                    Titre du sujet <span class="text-danger">*</span>
                </label>

                <input type="text"
                       name="titre"
                       id="titre"
                       class="form-control @error('titre') is-invalid @enderror"
                       value="{{ old('titre', $sujet->titre) }}"
                       required>

                @error('titre')
                    <div class="invalid-feedback">{{ $message }}</div>
                @enderror
            </div>
            <br>
            {{-- Description --}}
            <div class="mb-3">
                <label for="description_spfe" class="form-label">
                    Description du sujet
                </label>

                <textarea name="description_spfe"
                          id="description_spfe"
                          rows="5"
                          class="form-control @error('description_spfe') is-invalid @enderror">{{ old('description_spfe', $sujet->description_spfe) }}</textarea>

                @error('description_spfe')
                    <div class="invalid-feedback">{{ $message }}</div>
                @enderror
            </div>
            <br>
            {{-- Statut --}}
            <div class="mb-3">
                <label class="form-label">Statut du sujet</label>

                <input type="text"
                       class="form-control"
                       value="{{ $sujet->statut === 'propose' ? 'Proposé' : 'Affecté' }}"
                       disabled>
            </div>
            <br>
            {{-- Boutons --}}
            <div class="d-flex justify-content-end gap-2">

                <a href="{{ route('Enseignant.PFE.sujets') }}"
                   class="btn-cours btn-consulter">
                    Annuler
                </a>
                &nbsp;&nbsp;&nbsp;&nbsp;
                <button type="submit" class="btn-cours btn-consulter">
                    <i class="bi bi-save"></i>
                    Enregistrer les modifications
                </button>

            </div>

        </form>

    </div>
</div>
