# 處理 SMB 路徑
handle_smb_path() {
    local smb_path="$1"
    local mount_point="/tmp/smb_mount_$$"
    
    # 解析 SMB 路徑
    if [[ "$smb_path" =~ ^smb://([^/]+)/(.+)$ ]]; then
        local server="${BASH_REMATCH[1]}"
        local share_path="${BASH_REMATCH[2]}"
        
        echo -e "${YELLOW}偵測到 SMB 路徑，準備掛載...${NC}"
        echo "伺服器: $server"
        echo "路徑: $share_path"
        echo ""
        
        # 獲取認證資訊
        read -p "請輸入用戶名: " username
        read -s -p "請輸入密碼: " password
        echo ""
        
        # 清理舊掛載點
        [ -d "$mount_point" ] && rmdir "$mount_point" 2>/dev/null
        
        # 創建掛載點
        mkdir -p "$mount_point"
        
        # 嘗試掛載
        if [[ "$OSTYPE" == "darwin"* ]]; then
            # macOS
            mount -t smbfs "//$username:$password@$server/${share_path%%/*}" "$mount_point"
        else
            # Linux
            mount -t cifs "//$server/${share_path%%/*}" "$mount_point" -o username="$username",password="$password"
        fi
        
        if [[ $? -eq 0 ]]; then
            local remaining_path="${share_path#*/}"
            if [[ "$remaining_path" == "$share_path" ]]; then
                remaining_path=""
            fi
            
            local final_path="$mount_point"
            [[ -n "$remaining_path" ]] && final_path="$mount_point/$remaining_path"
            
            echo -e "${GREEN}✅ SMB 共享掛載成功！${NC}"
            echo "掛載點: $final_path"
            echo "$mount_point" # 返回掛載點供後續清理
            echo "$final_path"  # 返回完整路徑
            return 0
        else
            echo -e "${RED}❌ 掛載 SMB 共享失敗${NC}"
            rmdir "$mount_point" 2>/dev/null
            return 1
        fi
    else
        echo -e "${RED}無效的 SMB 路徑格式${NC}"
        return 1
    fi
}

# 清理掛載
cleanup_mount() {
    local mount_point="$1"
    if [[ -n "$mount_point" && -d "$mount_point" ]]; then
        echo -e "${YELLOW}正在清理掛載點...${NC}"
        umount "$mount_point" 2>/dev/null
        rmdir "$mount_point" 2>/dev/null
    fi
}