package com.biblia;

import com.biblia.entidad.Personajes;
import net.fabricmc.api.ModInitializer;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Punto de entrada del mod (lado comun: servidor y cliente).
 *
 * La logica de la historia (capitulo actual, saltos, misiones) vive en el datapack
 * (carpeta datapack/biblia). Este mod se encarga de lo que el datapack no puede:
 * personajes con skin propia, interfaz, camara y otras mecanicas.
 */
public class BibliaMod implements ModInitializer {
	public static final String MOD_ID = "biblia";
	public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

	@Override
	public void onInitialize() {
		Personajes.registrar();
		LOGGER.info("Mod Biblia cargado.");
	}
}
