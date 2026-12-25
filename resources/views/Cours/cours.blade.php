@include('layouts.haut', [
    'titre' => 'UniGest — Supports de cours'
])

<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2>Supports de cours</h2>
            <p class="text-muted">Gestion de vos documents pédagogiques</p>
        </div>
        <br>
        <a href="{{ route('Cours.cours.create') }}"
           class="btn-cours btn-consulter">
            + Déposer un document
        </a>
    </div>

    <div class="row g-3 mb-4">
        <br>
        {{-- Filière --}}
        <div class="col-md-5">
            <label for="idFiliere" class="form-label">
                Filière
            </label>
            <select id="idFiliere"
                    class="form-select champ-recherche"
                    data-url="{{ route('Cours.cours.modules', ['idFiliere' => '__ID__']) }}">
                <option value="">Choisir une filière</option>
                @foreach($filieres as $filiere)
                    <option value="{{ $filiere->IDFILIERE }}"
                        {{ $idFiliere == $filiere->IDFILIERE ? 'selected' : '' }}>
                        {{ $filiere->nom }}
                    </option>
                @endforeach
            </select>
        </div>
        <br>
        {{-- Module et bouton --}}
        <div class="col-md-5">
            <form action="{{ route('Cours.cours') }}"
                method="GET"
                id="formModule">
                <input type="hidden"
                    name="idFiliere"
                    id="filiereHidden"
                    value="{{ $idFiliere }}">
                <label for="idModule" class="form-label">
                    Module
                </label>
                <select name="idModule"
                        id="idModule"
                        class="form-select champ-recherche"
                        required>

                    <option value="">Choisir un module</option>
                    @foreach($modules as $module)
                        <option value="{{ $module->IDMODULE }}"
                            {{ $idModule == $module->IDMODULE ? 'selected' : '' }}>
                            {{ $module->intitule }}
                        </option>
                    @endforeach
                </select>
                <br>
                <br>
                <button type="submit" class="btn-cours btn-consulter">
                    Afficher
                </button>
            </form>
        </div>
    </div>

    @if($idFiliere && $idModule && $cours->isEmpty())
        <div class="alert alert-info">
            Aucun document déposé pour ce module.
        </div>
    @else
    <br>
        
        <div class="card span-2">
            <table class="table table-bordered table-hover">

                <thead>
                    <tr>
                        <th>Titre</th>
                        <th>Type</th>
                        <th>Date de publication</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                    <tbody>
                        @foreach($cours as $document)
                        
                            <tr>
                                <td>{{ $document->titre }}</td>
                                <td>{{ $document->type_cours }}</td>
                                <td>{{ $document->date_pub }}</td>
                                <td>
                                    <div class="cours-actions">
                                        <a href="{{ route('Cours.cours.consulter', $document->IDCOURS) }}"
                                        target="_blank"
                                        class="btn-cours btn-consulter">
                                            <i class="bi bi-eye"></i>
                                            Consulter
                                        </a>
                                        <a href="{{ route('Cours.cours.telecharger', $document->IDCOURS) }}"
                                        class="btn-cours btn-telecharger">
                                            <i class="bi bi-download"></i>
                                            Télécharger
                                        </a>
                                        <form action="{{ route('Cours.cours.supprimer', $document->IDCOURS) }}"
                                            method="POST"
                                            onsubmit="return confirm('Voulez-vous vraiment supprimer ce document ?')">

                                            @csrf
                                            @method('DELETE')

                                            <button type="submit" class="btn-cours btn-supprimer">
                                                <i class="bi bi-trash"></i>
                                                Supprimer
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
            </table>
        </div>
    @endif
</div>

