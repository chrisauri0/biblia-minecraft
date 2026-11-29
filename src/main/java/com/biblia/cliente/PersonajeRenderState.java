package com.biblia.cliente;

import com.biblia.entidad.PersonajeEntity;
import net.minecraft.client.renderer.entity.state.HumanoidRenderState;

/** Datos que el renderer necesita en cada cuadro: la skin del personaje. */
public class PersonajeRenderState extends HumanoidRenderState {
	public String skin = PersonajeEntity.SKIN_POR_DEFECTO;
}
