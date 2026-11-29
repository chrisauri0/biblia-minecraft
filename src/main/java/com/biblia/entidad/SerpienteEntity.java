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
 * La serpiente del Eden (Genesis 3). No camina; ondula en su lugar y mira a los jugadores.
 * NBT "Erguida": 1b = cabeza levantada (tentando a Eva), 0b = arrastrandose (despues de Genesis 3:14).
 *   summon biblia:serpiente ~ ~ ~ {Erguida:1b}
 *   data merge entity @e[type=biblia:serpiente,limit=1] {Erguida:0b}
 */
public class SerpienteEntity extends PathfinderMob {
	private static final EntityDataAccessor<Boolean> ERGUIDA =
			SynchedEntityData.defineId(SerpienteEntity.class, EntityDataSerializers.BOOLEAN);

	public SerpienteEntity(EntityType<? extends PathfinderMob> tipo, Level nivel) {
		super(tipo, nivel);
		this.setPersistenceRequired();
	}

	@Override
	protected void defineSynchedData(SynchedEntityData.Builder datos) {
		super.defineSynchedData(datos);
		datos.define(ERGUIDA, false);
	}

	@Override
	protected void registerGoals() {
		this.goalSelector.addGoal(1, new LookAtPlayerGoal(this, Player.class, 8.0F));
		this.goalSelector.addGoal(2, new RandomLookAroundGoal(this));
	}

	public boolean isErguida() {
		return this.entityData.get(ERGUIDA);
	}

	public void setErguida(boolean erguida) {
		this.entityData.set(ERGUIDA, erguida);
	}

	@Override
	protected void addAdditionalSaveData(ValueOutput salida) {
		super.addAdditionalSaveData(salida);
		salida.putBoolean("Erguida", this.isErguida());
	}

	@Override
	protected void readAdditionalSaveData(ValueInput entrada) {
		super.readAdditionalSaveData(entrada);
		this.setErguida(entrada.getBooleanOr("Erguida", false));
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
