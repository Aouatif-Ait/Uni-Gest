
{{-- resources/views/layouts/bas.blade.php --}}

            </main>

            {{-- FOOTER --}}
            <footer class="app-footer">

                <div class="footer-section">
                    <h4>UniGest</h4>
                    <p>Plateforme de gestion universitaire</p>
                </div>

                <div class="footer-section">
                    <h4>Contact</h4>

                    <p>
                        <span>✉</span>
                        Email : contactfsas@uca.ac.ma
                    </p>

                    <p>
                        <span>☎</span>
                        Téléphone : +212 5 05 05 05 05
                    </p>

                    <p>
                        <span>📍</span>
                        Faculté des Sciences Appliquées de Safi
                    </p>
                </div>

                <div class="footer-section">
                    <h4>Informations</h4>
                    <p>Support et assistance</p>
                    <p>© {{ date('Y') }} UniGest</p>
                </div>

            </footer>

        </div>
    </div>
    {{-- Scripts des pages --}}
        @stack('scripts')
    </body>
</html>
