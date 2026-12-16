@include('layouts.haut')

<div class="container mt-4">
    <form method="POST" action="{{ $filiere->exists ? route('filieres.update', $filiere) : route('filieres.store') }}">
        @csrf
        @if($filiere->exists) @method('PUT') @endif

        <input name="nom" class="form-control mb-2" placeholder="Nom" value="{{ old('nom', $filiere->nom) }}">
        <input name="code" class="form-control mb-2" placeholder="Code (ex : CS)" value="{{ old('code', $filiere->code) }}">

        <select name="IDCYCLE" class="form-select mb-2">
            @foreach($cycles as $cycle)
                <option value="{{ $cycle->getKey() }}" @selected(old('IDCYCLE', $filiere->IDCYCLE) == $cycle->getKey())>
                    {{ $cycle->libelle }}
                </option>
            @endforeach
        </select>

        @if($errors->any())
            <div class="alert alert-danger">{{ $errors->first() }}</div>
        @endif

        <button class="btn btn-success">Enregistrer</button>
    </form>
</div>