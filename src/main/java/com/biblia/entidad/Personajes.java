package com.biblia.entidad;

import com.biblia.BibliaMod;
import net.fabricmc.fabric.api.object.builder.v1.entity.FabricDefaultAttributeRegistry;
import net.minecraft.core.Registry;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.core.registries.Registries;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.MobCategory;
import net.minecraft.world.entity.PathfinderMob;

/**
 * Registro de las entidades de personaje (y de la serpiente del Eden).
 *
 * Hay dos tipos que solo cambian el modelo: brazos anchos ("personaje") y brazos delgados
 * ("personaje_delgado"), igual que las dos skins de jugador de Minecraft.
 * Ejemplo desde un comando:
 *   summon biblia:personaje ~ ~ ~ {Skin:"adan",CustomName:"Adan",CustomNameVisible:1b}
 */
public final class Personajes {
	public static final EntityType<PersonajeEntity> PERSONAJE = registrar("personaje");
	public static final EntityType<PersonajeEntity> PERSONAJE_DELGADO = registrar("personaje_delgado");
	public static final EntityType<SerpienteEntity> SERPIENTE = registrarSerpiente();

	private Personajes() {
	}

	private static EntityType<PersonajeEntity> registrar(String nombre) {
		ResourceKey<EntityType<?>> clave = ResourceKey.create(Registries.ENTITY_TYPE,
				Identifier.fromNamespaceAndPath(BibliaMod.MOD_ID, nombre));
		EntityType<PersonajeEntity> tipo = EntityType.Builder.of(PersonajeEntity::new, MobCategory.CREATURE)
				.sized(0.6F, 1.8F)
				.eyeHeight(1.62F)
				.build(clave);
		return Registry.register(BuiltInRegistries.ENTITY_TYPE, clave, tipo);
	}

	private static EntityType<SerpienteEntity> registrarSerpiente() {
		ResourceKey<EntityType<?>> clave = ResourceKey.create(Registries.ENTITY_TYPE,
				Identifier.fromNamespaceAndPath(BibliaMod.MOD_ID, "serpiente"));
		EntityType<SerpienteEntity> tipo = EntityType.Builder.of(SerpienteEntity::new, MobCategory.CREATURE)
				.sized(0.7F, 0.5F)
				.eyeHeight(0.3F)
				.build(clave);
		return Registry.register(BuiltInRegistries.ENTITY_TYPE, clave, tipo);
	}

	/** Se llama desde BibliaMod.onInitialize(). Carga las clases y registra los atributos. */
	public static void registrar() {
		FabricDefaultAttributeRegistry.register(PERSONAJE, PathfinderMob.createMobAttributes());
		FabricDefaultAttributeRegistry.register(PERSONAJE_DELGADO, PathfinderMob.createMobAttributes());
		FabricDefaultAttributeRegistry.register(SERPIENTE, PathfinderMob.createMobAttributes());
	}
}
