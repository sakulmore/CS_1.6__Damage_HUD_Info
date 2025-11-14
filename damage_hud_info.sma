#include <amxmodx>
#include <hamsandwich>
#include <cstrike>

#define PLUGIN_NAME    "Damage HUD Info"
#define PLUGIN_VERSION "1.0"
#define PLUGIN_AUTHOR  "sakulmore"

new g_pCvarFriendlyFire;
new g_HudSync;

public plugin_init()
{
    register_plugin(PLUGIN_NAME, PLUGIN_VERSION, PLUGIN_AUTHOR);

    RegisterHam(Ham_TakeDamage, "player", "OnPlayerTakeDamage_Post", 1);
    g_pCvarFriendlyFire = get_cvar_pointer("mp_friendlyfire");

    g_HudSync = CreateHudSyncObj();
}

public OnPlayerTakeDamage_Post(victim, inflictor, attacker, Float:damage, damagebits)
{
    if (attacker <= 0 || attacker > 32 || attacker == victim)
        return HAM_IGNORED;

    if (!is_user_connected(attacker) || !is_user_connected(victim))
        return HAM_IGNORED;

    new attackerTeam = get_user_team(attacker);
    new victimTeam   = get_user_team(victim);

    if (attackerTeam == victimTeam && (attackerTeam == 1 || attackerTeam == 2))
    {
        if (g_pCvarFriendlyFire && !get_pcvar_num(g_pCvarFriendlyFire))
        {
            set_hudmessage(100, 150, 255, -1.0, 0.35, 0, 0.0, 1.0, 0.0, 0.0, 3);
            ShowSyncHudMsg(attacker, g_HudSync, "TeamKill is disabled!");
            return HAM_IGNORED;
        }
    }

    if (damage <= 0.0)
        return HAM_IGNORED;

    new iDamage = floatround(damage, floatround_round);

    set_hudmessage(100, 150, 255, -1.0, 0.35, 0, 0.0, 1.0, 0.0, 0.0, 3);
    ShowSyncHudMsg(attacker, g_HudSync, "%d", iDamage);

    return HAM_IGNORED;
}