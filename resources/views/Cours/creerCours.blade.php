
@include('layouts.haut', [
    'titre' => 'UniGest — Déposer un document'
])

<div class="container mt-4">

    <div class="mb-4">
        <h2>Déposer un document</h2>
        <p class="text-muted">
            Ajouter un support pédagogique pour vos étudiants
        </p>
    </div>

    @if ($errors->any())
        <div class="alert alert-danger">
            <ul class="mb-0">
                @foreach ($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <form action="{{ route('Cours.cours.store') }}"
          method="POST"
          enctype="multipart/form-data">

        @csrf
        <br>
        <div class="mb-3">
            <label class="form-label">Titre du document</label>
            <input type="text"
                   name="titre"
                   class="form-control champ-recherche"
                   value="{{ old('titre') }}"
                   required>
        </div>
        <br>
        <div class="mb-3">
            <label class="form-label">Type de document</label>
        
            <select name="type_cours" class="form-control champ-recherche" required>
                <option value="">Choisir un type</option>
                <option value="cours" {{ old('type_cours') == 'cours' ? 'selected' : '' }}>Cours</option>
                <option value="TD" {{ old('type_cours') == 'TD' ? 'selected' : '' }}>TD</option>
                <option value="TP" {{ old('type_cours') == 'TP' ? 'selected' : '' }}>TP</option>
            </select>
        </div>
        <br>
        <div class="mb-3">
            <label class="form-label">Module</label>
            <select name="IDMODULE" class="form-control champ-recherche" required>
                <option value="">Choisir un module</option>
                @foreach ($modules as $module)
                    <option value="{{ $module->IDMODULE }}"
                        {{ old('IDMODULE') == $module->IDMODULE ? 'selected' : '' }}>
                        {{ $module->intitule }}
                    </option>
                @endforeach
            </select>
        </div>
        <br>
        <div class="mb-3">
            <label class="form-label">Année universitaire</label>
            <select name="IDANNEE" class="form-control champ-recherche" required>
                <option value="">Choisir une année</option>
                @foreach ($annees as $annee)
                    <option value="{{ $annee->IDANNEE }}"
                        {{ old('IDANNEE') == $annee->IDANNEE ? 'selected' : '' }}>
                        {{ $annee->libelle }}
                    </option>
                @endforeach
            </select>
        </div>
        <br>
        <div class="mb-3">
            <label class="form-label">Fichier</label>
            <input type="file"
                   name="fichier"
                   class="form-control"
                   accept=".pdf,.doc,.docx,.ppt,.pptx"
                   required>
            <small class="text-muted">
                Formats acceptés : PDF, DOC, DOCX, PPT, PPTX
            </small>
        </div>
        <br>
        <button type="submit" class="btn-cours btn-consulter">
            Déposer le document
        </button>
        
        <a href="{{ route('Cours.cours') }}"
           class="btn-cours btn-consulter">
            Annuler
        </a>
    </form>
</div>

