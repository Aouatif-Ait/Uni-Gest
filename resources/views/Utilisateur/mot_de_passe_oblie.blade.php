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

            <h2>Mot de passe oublié ?</h2>

            <p>
                Entrez votre adresse email pour recevoir
                un lien de réinitialisation de votre mot de passe.
            </p>
        </div>

        @if(session('success'))
            <div class="alert alert-success">
                {{ session('success') }}
            </div>
        @endif

        @if($errors->any())
            <div class="alert alert-danger">
                @foreach($errors->all() as $error)
                    <p>{{ $error }}</p>
                @endforeach
            </div>
        @endif

        <form action="{{ route('password.email') }}" method="POST">
            @csrf

            <div class="form-group">
                <label for="email">Adresse email</label>

                <input
                    type="email"
                    id="email"
                    name="email"
                    value="{{ old('email') }}"
                    placeholder="exemple@email.com"
                    required
                >
            </div>

            <button type="submit" class="register-submit">
                {{-- Icône envoyer --}}
                <svg viewBox="0 0 24 24" aria-hidden="true">
                    <path d="M22 2 11 13"/>
                    <path d="M22 2 15 22l-4-9-9-4 20-7z"/>
                </svg>
                Envoyer le lien
            </button>
        </form>

        <div class="register-footer">
            <a href="{{ route('login') }}">
                {{-- Icône retour --}}
                <svg viewBox="0 0 24 24" aria-hidden="true">
                    <path d="M19 12H5"/>
                    <path d="m12 19-7-7 7-7"/>
                </svg>
                Retour à la connexion
            </a>
        </div>

    </div>
</div>

@include('layouts.bas')