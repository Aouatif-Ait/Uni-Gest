
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */

public function up(): void
{
    Schema::table('Cours', function (Blueprint $table) {
        // Corriger le type de IDANNEE : INT signé
        $table->integer('IDANNEE')->nullable()->change();
    });

    Schema::table('Cours', function (Blueprint $table) {
        // Ajouter la clé étrangère
        $table->foreign('IDANNEE')
              ->references('IDANNEE')
              ->on('Anneeuniv')
              ->onUpdate('cascade')
              ->onDelete('restrict');
    });
}


    /**
     * Reverse the migrations.
     */
    public function down(): void
{
    Schema::table('Cours', function (Blueprint $table) {
        $table->dropForeign(['IDANNEE']);
        $table->dropColumn('IDANNEE');
    });
}
};

