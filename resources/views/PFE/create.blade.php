@include('layouts.haut', [
    'titre' => 'UniGest — Ajouter un sujet PFE'
])

<section class="welcome">
    <h1>Ajouter un sujet PFE</h1>
    <p>Proposez un nouveau sujet de projet de fin d'études.</p>
</section>

<div class="card shadow-sm border-0 mt-4">
    <div class="card-header bg-white">
        <h5 class="mb-0">Informations du sujet</h5>
    </div>
    <br>
    <div class="card-body">

        @if(session('erreur'))
            <div class="alert alert-danger">
                {{ session('erreur') }}
            </div>
        @endif

        <form action="{{ route('Enseignant.PFE.sujets.store') }}"
              method="POST">

            @csrf
            
            <div class="mb-3">
                <label for="titre" class="form-label">
                    Titre du sujet <span class="text-danger">*</span>
                </label>
                
                <input type="text"
                       name="titre"
                       id="titre"
                       class="form-control champ-recherche @error('titre') is-invalid @enderror"
                       value="{{ old('titre') }}"
                       placeholder="Exemple : Développement d'une application intelligente"
                       required>
                
                @error('titre')
                    <div class="invalid-feedback">{{ $message }}</div>
                @enderror
            </div>
            <br>
            <div class="mb-3">
                <label for="description_spfe" class="form-label">
                    Description du sujet
                </label>

                <textarea name="description_spfe"
                          id="description_spfe"
                          rows="5"
                          class="form-control champ-recherche @error('description_spfe') is-invalid @enderror"
                          placeholder="Décrivez les objectifs et les détails du sujet...">{{ old('description_spfe') }}</textarea>

                @error('description_spfe')
                    <div class="invalid-feedback">{{ $message }}</div>
                @enderror
            </div>
            <br>
            <div class="mb-3">
                <label class="form-label">Année universitaire</label>

                <input type="text"
                    class="form-control champ-recherche"
                    value="{{ date('Y', strtotime($annee->date_debut)) }}/{{ date('Y', strtotime($annee->date_fin)) }}"
                    disabled>
            </div>
            <br>
            <div class="d-flex justify-content-end gap-2">
                <a href="{{ route('Enseignant.PFE.sujets') }}"
                   class="btn-cours btn-consulter">
                    Annuler
                </a>
            &nbsp;&nbsp;&nbsp;&nbsp; 
                <button type="submit" class="btn-cours btn-consulter">
                    <i class="bi bi-save"></i>
                    Enregistrer le sujet
                </button>
            </div>

        </form>
    </div>
</div>

