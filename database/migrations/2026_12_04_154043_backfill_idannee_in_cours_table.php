
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        DB::statement("
            UPDATE Cours AS c
            INNER JOIN Anneeuniv AS a
                ON c.date_pub BETWEEN a.date_debut AND a.date_fin
            SET c.IDANNEE = a.IDANNEE
            WHERE c.IDANNEE IS NULL
        ");
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        // Aucune modification automatique des données lors du rollback.
    }
};
