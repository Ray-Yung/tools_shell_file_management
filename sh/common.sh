# 顏色定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color


# 顯示標題
show_header() {
    clear
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}        檔案時間整理器 v1.0           ${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo ""
}

# 顯示使用說明
show_help() {
    echo -e "${YELLOW}使用說明:${NC}"
    echo "  1. 輸入要整理的資料夾路徑"
    echo "  2. 選擇整理模式（複製或移動）"
    echo "  3. 程式會自動按照檔案創建時間分類到 YYYY-MM 格式的資料夾"
    echo ""
    echo -e "${YELLOW}功能特色:${NC}"
    echo "  • 自動偵測檔案創建時間"
    echo "  • 自動創建年月資料夾"
    echo "  • 支援複製或移動模式"
    echo "  • 詳細的處理進度顯示"
    echo "  • 安全性檢查"
    echo ""
}