@php
    use Illuminate\Support\Facades\Storage;
@endphp

@include('layouts.haut', [
    'titre' => 'UniGest — Supports de cours'
])

<div class="container mt-4">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2>Supports de cours</h2>
            <p class="text-muted">Gestion de vos documents pédagogiques</p>
        </div>

        <a href="{{ route('Enseignant.cours.create') }}"
           class="btn btn-primary">
            + Déposer un document
        </a>
    </div>

    @if(session('success'))
        <div class="alert alert-success">
            {{ session('success') }}
        </div>
    @endif

    @if($cours->isEmpty())

        <div class="alert alert-info">
            Aucun document déposé pour le moment.
        </div>

    @else

        <div class="table-responsive">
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
                                <a href="{{ Storage::url($document->chemin_fichier) }}"
                                   target="_blank"
                                   class="btn btn-sm btn-success">
                                    Consulter
                                </a>
                            </td>
                        </tr>
                    @endforeach
                </tbody>

            </table>
        </div>

    @endif

</div>
