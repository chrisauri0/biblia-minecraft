package com.biblia.cliente;

import com.biblia.BibliaMod;
import com.biblia.entidad.SerpienteEntity;
import net.minecraft.client.renderer.entity.EntityRendererProvider;
import net.minecraft.client.renderer.entity.MobRenderer;
import net.minecraft.resources.Identifier;

/** Dibuja la serpiente con su modelo propio. */
public class SerpienteRenderer extends MobRenderer<SerpienteEntity, SerpienteRenderState, SerpienteModel> {
	private static final Identifier TEXTURA =
			Identifier.fromNamespaceAndPath(BibliaMod.MOD_ID, "textures/entity/serpiente.png");

	public SerpienteRenderer(EntityRendererProvider.Context contexto) {
		super(contexto, new SerpienteModel(contexto.bakeLayer(SerpienteModel.CAPA)), 0.3F);
	}

	@Override
	public SerpienteRenderState createRenderState() {
		return new SerpienteRenderState();
	}

	@Override
	public void extractRenderState(SerpienteEntity serpiente, SerpienteRenderState estado, float tickParcial) {
		super.extractRenderState(serpiente, estado, tickParcial);
		estado.erguida = serpiente.isErguida();
	}

	@Override
	public Identifier getTextureLocation(SerpienteRenderState estado) {
		return TEXTURA;
	}
}
