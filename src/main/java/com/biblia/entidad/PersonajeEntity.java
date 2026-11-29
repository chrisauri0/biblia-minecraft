package com.biblia.entidad;

import net.minecraft.network.syncher.EntityDataAccessor;
import net.minecraft.network.syncher.EntityDataSerializers;
import net.minecraft.network.syncher.SynchedEntityData;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.PathfinderMob;
import net.minecraft.world.entity.ai.goal.LookAtPlayerGoal;
import net.minecraft.world.entity.ai.goal.RandomLookAroundGoal;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.storage.ValueInput;
import net.minecraft.world.level.storage.ValueOutput;

/**
 * Personaje de la historia (Adan, Eva, Cain...). Se queda en su lugar y mira a los jugadores cercanos.
 * La skin se elige con la etiqueta NBT "Skin": textures/entity/personaje/<Skin>.png dentro del mod.
 */
public class PersonajeEntity extends PathfinderMob {
	public static final String SKIN_POR_DEFECTO = "adan";
	private static final EntityDataAccessor<String> SKIN =
			SynchedEntityData.defineId(PersonajeEntity.class, EntityDataSerializers.STRING);

	public PersonajeEntity(EntityType<? extends PathfinderMob> tipo, Level nivel) {
		super(tipo, nivel);
		this.setPersistenceRequired();
	}

	@Override
	protected void defineSynchedData(SynchedEntityData.Builder datos) {
		super.defineSynchedData(datos);
		datos.define(SKIN, SKIN_POR_DEFECTO);
	}

	@Override
	protected void registerGoals() {
		// Solo mirar: los personajes no caminan solos; la historia los mueve con comandos.
		this.goalSelector.addGoal(1, new LookAtPlayerGoal(this, Player.class, 8.0F));
		this.goalSelector.addGoal(2, new RandomLookAroundGoal(this));
	}

	public String getSkin() {
		return this.entityData.get(SKIN);
	}

	public void setSkin(String skin) {
		// Solo caracteres validos en una ruta de textura; si no, la skin por defecto
		this.entityData.set(SKIN, skin != null && skin.matches("[a-z0-9_]+") ? skin : SKIN_POR_DEFECTO);
	}

	@Override
	protected void addAdditionalSaveData(ValueOutput salida) {
		super.addAdditionalSaveData(salida);
		salida.putString("Skin", this.getSkin());
	}

	@Override
	protected void readAdditionalSaveData(ValueInput entrada) {
		super.readAdditionalSaveData(entrada);
		this.setSkin(entrada.getStringOr("Skin", SKIN_POR_DEFECTO));
	}

	@Override
	public boolean removeWhenFarAway(double distancia) {
		return false;
	}

	@Override
	public boolean isPushable() {
		return false;
	}
}
