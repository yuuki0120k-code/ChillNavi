package common;

import java.io.Serializable;

public class SpotDTO implements Serializable {
    private int id;
    private String name;
    private String category;
    private int isOutdoor;
    private String openingHours;
    private int hasTable;           
    private int foodAllowed;        
    private int crowdLevel;
    private int vendingMachineDist;
    private int hasWifi;
    private int needsPermission;
    private int hasSocket;
    private String capacity;
    private String notes;

    // --- Getter and Setter ---

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public int getIsOutdoor() { return isOutdoor; }
    public void setIsOutdoor(int isOutdoor) { this.isOutdoor = isOutdoor; }

    public String getOpeningHours() { return openingHours; }
    public void setOpeningHours(String openingHours) { this.openingHours = openingHours; }

    public int getHasTable() { return hasTable; }
    public void setHasTable(int hasTable) { this.hasTable = hasTable; }

    public int getFoodAllowed() { return foodAllowed; }
    public void setFoodAllowed(int foodAllowed) { this.foodAllowed = foodAllowed; }

    public int getCrowdLevel() { return crowdLevel; }
    public void setCrowdLevel(int crowdLevel) { this.crowdLevel = crowdLevel; }

    public int getVendingMachineDist() { return vendingMachineDist; }
    public void setVendingMachineDist(int vendingMachineDist) { this.vendingMachineDist = vendingMachineDist; }

    public int getHasWifi() { return hasWifi; }
    public void setHasWifi(int hasWifi) { this.hasWifi = hasWifi; }

    public int getNeedsPermission() { return needsPermission; }
    public void setNeedsPermission(int needsPermission) { this.needsPermission = needsPermission; }

    public int getHasSocket() { return hasSocket; }
    public void setHasSocket(int hasSocket) { this.hasSocket = hasSocket; }

    public String getCapacity() { return capacity; }
    public void setCapacity(String capacity) { this.capacity = capacity; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
}