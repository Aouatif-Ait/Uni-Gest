
@include('layouts.haut', [
    'titre' => 'UniGest — Choix des sujets PFE'
])
<div class="pfe-container">

    {{-- En-tête --}}
    <section class="pfe-welcome">
        <h1>Choix des sujets PFE</h1>
        <p>Consultez les sujets proposés par les enseignants et sélectionnez vos trois préférences.</p>
    </section>

    {{-- Messages --}}
    @if(session('success'))
        <div class="alert alert-success">
            <i class="bi bi-check-circle-fill me-2"></i>
            {{ session('success') }}
        </div>
    @endif

    @if($errors->any())
        <div class="alert alert-danger">
            @foreach($errors->all() as $error)
                <div>{{ $error }}</div>
            @endforeach
        </div>
    @endif

    {{-- Mes choix --}}
    <div class="card border-0 shadow-sm mb-4">
        <div class="card-body p-4">

            <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-4">
                <h4 class="pfe-section-title mb-0">
                    <i class="bi bi-bookmark-check me-2"></i>
                    Mes choix de PFE
                </h4>

                <span class="pfe-count">
                    {{ $choix->count() }} / 3 choix
                </span>
            </div>

            @if($choix->isEmpty())

                <div class="pfe-empty">
                    <i class="bi bi-folder2-open fs-1"></i>
                    <p class="mt-2 mb-0">Vous n'avez pas encore sélectionné de sujet.</p>
                </div>

            @else

                <div class="row g-3">

                    @foreach($choix as $candidature)

                        <div class="col-md-4">
                            <div class="pfe-choice-card">

                                <span class="pfe-badge">
                                    Choix {{ $loop->iteration }}
                                </span>

                                <h6 class="mt-3 fw-bold">
                                    {{ $candidature->sujetpfe->titre }}
                                </h6>

                                <p class="pfe-teacher mb-2">
                                    <i class="bi bi-person"></i>
                                    {{ $candidature->sujetpfe->enseignant->utilisateur->nom ?? '' }}
                                    {{ $candidature->sujetpfe->enseignant->utilisateur->prenom ?? '' }}
                                </p>

                                <small class="text-muted">
                                    Statut : {{ $candidature->statut }}
                                </small>

                                @if($candidature->statut === 'en attente' && !$etudiant->IDPFE)
                                    <form method="POST"
                                          action="{{ route('PFE.sujets.destroy', $candidature->IDSUJET) }}"
                                          class="mt-3"
                                          onsubmit="return confirm('Voulez-vous retirer ce choix ?')">

                                        @csrf
                                        @method('DELETE')

                                        <button class="btn-retirer" type="submit">
                                            <i class="bi bi-trash"></i>
                                            Retirer
                                        </button>
                                    </form>
                                @endif

                            </div>
                        </div>

                    @endforeach

                </div>

            @endif

        </div>
    </div>
    <br>
    {{-- Liste des sujets --}}
    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
        <h4 class="pfe-section-title mb-0">
            <i class="bi bi-journal-text me-2"></i>
            Liste des sujets PFE
        </h4>
    </div>

    @php
        $enseignantsChoisis = $choix
            ->map(fn($c) => $c->sujetpfe->IDENSG);

        $choixBloques = $choix->contains(fn($c) => $c->statut !== 'en attente')
            || $etudiant->IDPFE !== null;
    @endphp

    @if($sujets->isEmpty())

        <div class="pfe-empty">
            <i class="bi bi-folder-x fs-1"></i>
            <h5 class="mt-3">Aucun sujet disponible</h5>
            <p class="mb-0">Aucun sujet PFE n'est proposé pour le moment.</p>
        </div>

    @else

        <div class="row g-4">

            @foreach($sujets as $sujet)

                @php
                    $dejaChoisi = $choix->contains('IDSUJET', $sujet->IDSUJET);
                    $memeEnseignant = $enseignantsChoisis->contains($sujet->IDENSG);
                    $affecte = $sujet->statut !== 'propose' || $sujet->pfes->isNotEmpty();

                    $peutChoisir = !$dejaChoisi
                        && !$memeEnseignant
                        && !$affecte
                        && !$choixBloques
                        && $choix->count() < 3;
                @endphp

                <div class="col-md-6 col-lg-4">

                    <div class="card pfe-card shadow-sm">

                        <div class="card-body d-flex flex-column">

                            <div class="d-flex justify-content-between align-items-start mb-3">

                                <span class="badge bg-light text-dark">
                                    Sujet PFE
                                </span>

                                @if($affecte)
                                    <span class="badge bg-success">Affecté</span>
                                @else
                                    <span class="badge bg-primary">Proposé</span>
                                @endif

                            </div>

                            <h5>{{ $sujet->titre }}</h5>

                            <p class="pfe-description">
                                {{ $sujet->description_spfe
                                    ? Str::limit($sujet->description_spfe, 130)
                                    : 'Aucune description disponible.' }}
                            </p>

                            <div class="pfe-teacher mb-3">
                                <i class="bi bi-person-badge me-1"></i>
                                <strong>Enseignant :</strong>
                                {{ $sujet->enseignant->utilisateur->nom ?? '' }}
                                {{ $sujet->enseignant->utilisateur->prenom ?? '' }}
                            </div>

                            <div class="mt-auto">

                                @if($dejaChoisi)

                                    <button class="btn btn-success w-100" disabled>
                                        <i class="bi bi-check-circle me-1"></i>
                                        Déjà sélectionné
                                    </button>

                                @elseif($choixBloques)

                                    <button class="btn btn-secondary w-100" disabled>
                                        Sélection verrouillée
                                    </button>

                                @elseif($affecte)

                                    <button class="btn btn-secondary w-100" disabled>
                                        Sujet indisponible
                                    </button>

                                @elseif($memeEnseignant)

                                    <button class="btn btn-secondary w-100" disabled>
                                        Enseignant déjà choisi
                                    </button>

                                @elseif($choix->count() >= 3)

                                    <button class="btn btn-secondary w-100" disabled>
                                        Maximum atteint (3/3)
                                    </button>

                                @else

                                    <form method="POST"
                                          action="{{ route('PFE.sujets.store') }}"
                                          onsubmit="return confirm('Confirmer la sélection de ce sujet ?')">

                                        @csrf

                                        <input type="hidden"
                                               name="IDSUJET"
                                               value="{{ $sujet->IDSUJET }}">

                                        <button type="submit" class="btn-choisir w-100">
                                            <i class="bi bi-plus-circle me-1"></i>
                                            Choisir ce sujet
                                        </button>

                                    </form>

                                @endif

                            </div>

                        </div>

                    </div>

                </div>

            @endforeach

        </div>

    @endif

</div>
