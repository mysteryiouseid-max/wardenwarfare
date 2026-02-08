using UnityEngine;
using System.IO;
using System.Runtime.Serialization.Formatters.Binary;

public static class SaveSystem
{
    private static string savePath = Application.persistentDataPath + "/prisonempire.save";
    
    public static void SavePlayerData(PlayerData data)
    {
        BinaryFormatter formatter = new BinaryFormatter();
        FileStream stream = new FileStream(savePath, FileMode.Create);
        
        PlayerDataWrapper wrapper = new PlayerDataWrapper(data);
        formatter.Serialize(stream, wrapper);
        stream.Close();
    }
    
    public static PlayerData LoadPlayerData()
    {
        if (File.Exists(savePath))
        {
            BinaryFormatter formatter = new BinaryFormatter();
            FileStream stream = new FileStream(savePath, FileMode.Open);
            
            PlayerDataWrapper wrapper = formatter.Deserialize(stream) as PlayerDataWrapper;
            stream.Close();
            
            if (wrapper != null)
            {
                return wrapper.Unwrap();
            }
        }
        
        return null;
    }
    
    public static void DeleteSaveData()
    {
        if (File.Exists(savePath))
        {
            File.Delete(savePath);
        }
    }
    
    public static bool SaveExists()
    {
        return File.Exists(savePath);
    }
}

[System.Serializable]
public class PlayerDataWrapper
{
    public string playerId;
    public string playerName;
    public int level;
    public int experience;
    public float[] resourceData;
    public string buildingDataJson;
    public string gangsterDataJson;
    
    public PlayerDataWrapper(PlayerData data)
    {
        playerId = data.playerId;
        playerName = data.playerName;
        level = data.level;
        experience = data.experience;
        
        resourceData = new float[] {
            data.resources.smokes,
            data.resources.blades,
            data.resources.moonshine,
            data.resources.drugs
        };
        
        buildingDataJson = JsonUtility.ToJson(data.buildings);
        gangsterDataJson = JsonUtility.ToJson(data.gangsters);
    }
    
    public PlayerData Unwrap()
    {
        PlayerData data = new PlayerData();
        data.playerId = playerId;
        data.playerName = playerName;
        data.level = level;
        data.experience = experience;
        
        data.resources = new ResourceData
        {
            smokes = (int)resourceData[0],
            blades = (int)resourceData[1],
            moonshine = (int)resourceData[2],
            drugs = (int)resourceData[3]
        };
        
        // Deserialize lists
        if (!string.IsNullOrEmpty(buildingDataJson))
        {
            data.buildings = JsonUtility.FromJson<System.Collections.Generic.List<BuildingData>>(buildingDataJson);
        }
        
        if (!string.IsNullOrEmpty(gangsterDataJson))
        {
            data.gangsters = JsonUtility.FromJson<System.Collections.Generic.List<GangsterData>>(gangsterDataJson);
        }
        
        return data;
    }
}