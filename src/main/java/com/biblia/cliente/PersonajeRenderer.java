package com.biblia.cliente;

import com.biblia.BibliaMod;
import com.biblia.entidad.PersonajeEntity;
import net.minecraft.client.model.HumanoidModel;
import net.minecraft.client.model.geom.ModelLayerLocation;
import net.minecraft.client.renderer.entity.EntityRendererProvider;
import net.minecraft.client.renderer.entity.HumanoidMobRenderer;
import net.minecraft.resources.Identifier;

/**
 * Dibuja al personaje con el modelo de jugador (ancho o delgado) y la skin indicada en su NBT.
 * Textura: assets/biblia/textures/entity/personaje/<skin>.png (formato de skin de jugador de 64x64).
 */
public class PersonajeRenderer
		extends HumanoidMobRenderer<PersonajeEntity, PersonajeRenderState, HumanoidModel<PersonajeRenderState>> {

	public PersonajeRenderer(EntityRendererProvider.Context contexto, ModelLayerLocation capa) {
		super(contexto, new HumanoidModel<>(contexto.bakeLayer(capa)), 0.5F);
	}

	@Override
	public PersonajeRenderState createRenderState() {
		return new PersonajeRenderState();
	}

	@Override
	public void extractRenderState(PersonajeEntity personaje, PersonajeRenderState estado, float tickParcial) {
		super.extractRenderState(personaje, estado, tickParcial);
		estado.skin = personaje.getSkin();
	}

	@Override
	public Identifier getTextureLocation(PersonajeRenderState estado) {
		return Identifier.fromNamespaceAndPath(BibliaMod.MOD_ID, "textures/entity/personaje/" + estado.skin + ".png");
	}
}
