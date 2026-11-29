package com.biblia.cliente;

import com.biblia.BibliaMod;
import net.minecraft.client.model.EntityModel;
import net.minecraft.client.model.geom.ModelLayerLocation;
import net.minecraft.client.model.geom.ModelPart;
import net.minecraft.client.model.geom.PartPose;
import net.minecraft.client.model.geom.builders.CubeListBuilder;
import net.minecraft.client.model.geom.builders.LayerDefinition;
import net.minecraft.client.model.geom.builders.MeshDefinition;
import net.minecraft.client.model.geom.builders.PartDefinition;
import net.minecraft.resources.Identifier;
import net.minecraft.util.Mth;

/**
 * Modelo de la serpiente: un segmento central del que salen dos cadenas,
 * hacia adelante (cuello1 -> cuello2 -> cabeza) y hacia atras (cola1 ... cola5).
 * Asi la parte delantera se puede levantar sin mover la cola.
 * Textura de 64x32: assets/biblia/textures/entity/serpiente.png (la genera scripts/generar-skins.py).
 */
public class SerpienteModel extends EntityModel<SerpienteRenderState> {
	public static final ModelLayerLocation CAPA =
			new ModelLayerLocation(Identifier.fromNamespaceAndPath(BibliaMod.MOD_ID, "serpiente"), "main");

	private final ModelPart medio;
	private final ModelPart cuello1;
	private final ModelPart cuello2;
	private final ModelPart cabeza;
	private final ModelPart lengua;
	private final ModelPart[] cola = new ModelPart[5];

	public SerpienteModel(ModelPart raiz) {
		super(raiz);
		this.medio = raiz.getChild("medio");
		this.cuello1 = this.medio.getChild("cuello1");
		this.cuello2 = this.cuello1.getChild("cuello2");
		this.cabeza = this.cuello2.getChild("cabeza");
		this.lengua = this.cabeza.getChild("lengua");
		ModelPart parte = this.medio;
		for (int i = 0; i < this.cola.length; i++) {
			parte = parte.getChild("cola" + (i + 1));
			this.cola[i] = parte;
		}
	}

	public static LayerDefinition createBodyLayer() {
		MeshDefinition malla = new MeshDefinition();
		PartDefinition raiz = malla.getRoot();
		// y = 24 es el suelo en coordenadas de modelo; el cuerpo mide 3 de alto
		PartDefinition medio = raiz.addOrReplaceChild("medio",
				CubeListBuilder.create().texOffs(0, 0).addBox(-1.5F, -1.5F, -2.0F, 3, 3, 4),
				PartPose.offset(0.0F, 22.5F, 0.0F));
		// Hacia adelante
		PartDefinition cuello1 = medio.addOrReplaceChild("cuello1",
				CubeListBuilder.create().texOffs(14, 0).addBox(-1.5F, -1.5F, -4.0F, 3, 3, 4),
				PartPose.offset(0.0F, 0.0F, -2.0F));
		PartDefinition cuello2 = cuello1.addOrReplaceChild("cuello2",
				CubeListBuilder.create().texOffs(28, 0).addBox(-1.5F, -1.5F, -4.0F, 3, 3, 4),
				PartPose.offset(0.0F, 0.0F, -4.0F));
		PartDefinition cabeza = cuello2.addOrReplaceChild("cabeza",
				CubeListBuilder.create().texOffs(0, 14).addBox(-2.0F, -1.5F, -4.0F, 4, 3, 4),
				PartPose.offset(0.0F, 0.0F, -4.0F));
		cabeza.addOrReplaceChild("lengua",
				CubeListBuilder.create().texOffs(16, 14).addBox(-0.5F, 0.5F, -2.0F, 1, 0, 2),
				PartPose.offset(0.0F, 0.0F, -4.0F));
		// Hacia atras (cada segmento cuelga del anterior)
		int[][] cola = {{42, 0, 3}, {0, 7, 3}, {14, 7, 2}, {26, 7, 2}, {38, 7, 1}};
		PartDefinition anterior = medio;
		float mitadAnterior = 1.5F; // mitad del grosor del segmento anterior
		float desde = 2.0F;         // donde termina el segmento anterior
		for (int i = 0; i < cola.length; i++) {
			int ancho = cola[i][2];
			float m = ancho / 2.0F;
			// Cada segmento se apoya en el suelo: baja lo que adelgaza respecto del anterior
			anterior = anterior.addOrReplaceChild("cola" + (i + 1),
					CubeListBuilder.create().texOffs(cola[i][0], cola[i][1]).addBox(-m, -m, 0.0F, ancho, ancho, 4),
					PartPose.offset(0.0F, mitadAnterior - m, desde));
			mitadAnterior = m;
			desde = 4.0F;
		}
		return LayerDefinition.create(malla, 64, 32);
	}

	@Override
	public void setupAnim(SerpienteRenderState estado) {
		super.setupAnim(estado);
		float t = estado.ageInTicks;
		// Ondulacion: una onda que recorre el cuerpo de la cabeza a la cola
		this.medio.yRot = Mth.sin(t * 0.2F) * 0.15F;
		for (int i = 0; i < this.cola.length; i++) {
			this.cola[i].yRot = Mth.sin(t * 0.2F - (i + 1) * 0.9F) * 0.35F;
		}
		if (estado.erguida) {
			// Parte delantera levantada, cabeza mirando al frente
			this.cuello1.xRot = -1.1F;
			this.cuello2.xRot = 0.35F;
			this.cabeza.xRot = 0.75F;
			this.cuello1.yRot = Mth.sin(t * 0.1F) * 0.1F;
		} else {
			this.cuello1.yRot = Mth.sin(t * 0.2F + 0.9F) * 0.3F;
			this.cuello2.yRot = Mth.sin(t * 0.2F + 1.8F) * 0.3F;
		}
		// La cabeza sigue la mirada (yRot del estado = giro de la cabeza respecto del cuerpo, en grados)
		this.cabeza.yRot += estado.yRot * Mth.DEG_TO_RAD * 0.6F;
		// La lengua sale de vez en cuando
		this.lengua.visible = ((int) t % 40) < 6;
	}
}
