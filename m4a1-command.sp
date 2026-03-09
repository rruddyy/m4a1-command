#pragma semicolon 1
#pragma newdecls required

#include <sourcemod>
#include <sdktools>
#include <cstrike>

public Plugin myinfo = 
{
    name = "Buy M4A1",
    author = "Rudy",
    description = "Buy m4a1-s via chat",
    version = "1.0"
};

public Action OnClientSayCommand(int client, const char[] command, const char[] sArgs)
{
    if (!client || !IsClientInGame(client) || !IsPlayerAlive(client))
        return Plugin_Continue;

    if (StrEqual(sArgs, "m4a1", false))
    {
        if (GetClientTeam(client) != CS_TEAM_CT)
        {
            PrintToChat(client, " \x02★ ELITEGAMING.RO \x01» Doar echipa \x0BCT \x01poate cumpara aceasta arma.");
            return Plugin_Handled;
        }

        int money = GetEntProp(client, Prop_Send, "m_iAccount");
        if (money < 2900)
        {
            PrintToChat(client, " \x02★ ELITEGAMING.RO \x01» Nu ai suficienti bani ($2900).");
            return Plugin_Handled;
        }

        SetEntProp(client, Prop_Send, "m_iAccount", money - 2900);
        GivePlayerItem(client, "weapon_m4a1_silencer");
        PrintToChat(client, " \x02★ ELITEGAMING.RO \x01» Ai cumparat \x04M4A1-S \x01pentru \x02$2900\x01.");
        
        return Plugin_Handled;
    }

    return Plugin_Continue;
}
