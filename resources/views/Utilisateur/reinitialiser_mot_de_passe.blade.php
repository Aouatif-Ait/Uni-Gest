@include('layouts.haut')

<div class="register-container">
    <div class="register-card">

        <div class="register-header">
            <div class="register-icon">
                {{-- Icône cadenas --}}
                <svg viewBox="0 0 24 24" aria-hidden="true">
                    <rect x="4" y="11" width="16" height="10" rx="2"/>
                    <path d="M8 11V7a4 4 0 0 1 8 0v4"/>
                </svg>
            </div>
            <h2>Nouveau mot de passe</h2>

            <p>Veuillez saisir votre nouveau mot de passe.</p>
        </div>

        @if($errors->any())
            <div class="alert alert-danger">
                @foreach($errors->all() as $error)
                    <p>{{ $error }}</p>
                @endforeach
            </div>
        @endif

        <form action="{{ route('password.update') }}" method="POST">
            @csrf

            <input type="hidden" name="token" value="{{ $token }}">

            <div class="form-group">
                <label for="email">Adresse email</label>
                <input
                    type="email"
                    id="email"
                    name="email"
                    value="{{ old('email', $email) }}"
                    required
                >
            </div>
            <br>
            <div class="form-group">
                <label for="password">Nouveau mot de passe</label>
                <input
                    type="password"
                    id="password"
                    name="password"
                    placeholder="Minimum 8 caractères"
                    required
                >
            </div>
            <br>
            <div class="form-group">
                <label for="password_confirmation">
                    Confirmer le mot de passe
                </label>
                <input
                    type="password"
                    id="password_confirmation"
                    name="password_confirmation"
                    placeholder="Confirmer votre mot de passe"
                    required
                >
            </div>

            <button type="submit" class="register-submit">
                <i class="fas fa-check"></i>
                Réinitialiser le mot de passe
            </button>
        </form>

    </div>
</div>

@include('layouts.bas')
