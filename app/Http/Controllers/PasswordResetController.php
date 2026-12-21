<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Facades\Auth;

class PasswordResetController extends Controller{

    // Afficher la page Mot de passe oublié
    public function create(){
        return view('Utilisateur.mot_de_passe_oblie');
    }

    // Envoyer le lien de réinitialisation
    public function email(Request $request){

        $request->validate([
            'email' => 'required|email', ]);

        $status = Password::sendResetLink(
            $request->only('email')
        );

        if ($status === Password::RESET_LINK_SENT) {
            return back()->with(
                'success',
                'Un lien de réinitialisation a été envoyé à votre adresse email.'
            );
        }

        return back()->withErrors([
            'email' => __($status),
        ]);
    }

    // Afficher la page de nouveau mot de passe
    public function showResetForm(Request $request, string $token){

        return view('Utilisateur.reinitialiser_mot_de_passe', [
            'token' => $token,
            'email' => $request->email,
        ]);
    }

    // Enregistrer le nouveau mot de passe
    public function reset(Request $request){
        
        $request->validate([
            'token' => 'required',
            'email' => 'required|email',
            'password' => 'required|string|min:8|confirmed',
        ]);

        $status = Password::reset(
            $request->only(
                'email',
                'password',
                'password_confirmation',
                'token'
            ),
            function ($user, $password) {
                $user->mtpasse = $password;
                $user->save();
            }
        );

        if ($status === Password::PASSWORD_RESET) {

            $user = \App\Models\Utilisateur::where('email', $request->email)->first();

            Auth::login($user);
            $request->session()->regenerate();

            return match ($user->role) {
                'Administrateur' => redirect()->route('administrateur'),
                'Enseignant' => redirect()->route('enseignant'),
                'Etudiant' => redirect()->route('etudiant'),
                default => redirect()->route('login'),
            };
        }

        return back()->withErrors([
            'email' => [__($status)],
        ]);
    }
}