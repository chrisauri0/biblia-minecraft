package com.biblia.cliente;

import com.biblia.entidad.Personajes;
import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.rendering.v1.ModelLayerRegistry;
import net.fabricmc.fabric.api.client.rendering.v1.EntityRendererRegistry;
import net.minecraft.client.model.geom.ModelLayers;

/** Punto de entrada del cliente: registra modelos y como se dibujan las entidades del mod. */
public class BibliaClient implements ClientModInitializer {
	@Override
	@SuppressWarnings("deprecation") // EntityRendererRegistry: funciona; se cambiara por la API nueva mas adelante
	public void onInitializeClient() {
		ModelLayerRegistry.registerModelLayer(SerpienteModel.CAPA, SerpienteModel::createBodyLayer);

		EntityRendererRegistry.register(Personajes.PERSONAJE,
				contexto -> new PersonajeRenderer(contexto, ModelLayers.PLAYER));
		EntityRendererRegistry.register(Personajes.PERSONAJE_DELGADO,
				contexto -> new PersonajeRenderer(contexto, ModelLayers.PLAYER_SLIM));
		EntityRendererRegistry.register(Personajes.SERPIENTE, SerpienteRenderer::new);
	}
}
