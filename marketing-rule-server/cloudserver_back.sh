#!/bin/bash
echo $*

echo 'options single-request-reopen' >> /etc/resolv.conf

APP_TYPE=1
[ ! -z "$APP_TYPE" ] || { echo "APP_TYPE 不能为空，请配置APP_TYPE，0为注册中心，1为非注册中心应用。";
        if [ "$1" = "stop" ]; then exit 0;
        else exit 1; fi; }

CLOUDSERVER_HOME="/opt/SpringCloud"
[ -d "$CLOUDSERVER_HOME" ] || { echo "CLOUDSERVER_HOME 路径不存在: $CLOUDSERVER_HOME";
        if [ "$1" = "stop" ]; then exit 0;
        else exit 1; fi; }

CONF_ENV=$1
[ ! -z "$CONF_ENV" ] || { echo "环境变量 CONF_ENV 为空或者配置错误！";
                if [ "$1" = "stop" ]; then exit 0;
        else exit 1; fi; }

LOG_LEVEL="WARN"
[ ! -z "$LOG_LEVEL" ] || { echo "环境变量 LOG_LEVEL 为空或者配置错误！";
               if [ "$1" = "stop" ]; then exit 0;
        else exit 1; fi; }

POD_NAME="ice-server.jar"
[ ! -z "$POD_NAME" ] || { echo "环境变量 POD_NAME 为空或者配置错误！";
               if [ "$1" = "stop" ]; then exit 0;
        else exit 1; fi; }

SERVICE_HOME="marketing-rule-navigator"
[ ! -z "$SERVICE_HOME" ] || { echo "SERVICE_HOME 该文件不存在或者没有权限: $SERVICE_HOME";
        if [ "$1" = "stop" ]; then exit 0;
        else exit 5; fi; }

APP_PARAM="-Xmx2458M -Xms2458M -Xss256K -XX:+AlwaysPreTouch -XX:-ResizePLAB -XX:+ParallelRefProcEnabled -XX:+ExplicitGCInvokesConcurrent -XX:+UnlockDiagnosticVMOptions -XX:ParGCCardsPerStrideChunk=4096 -XX:+UseBiasedLocking -XX:MetaspaceSize=128M -XX:+PrintGCDateStamps -XX:+PrintGCTimeStamps -XX:+PrintGCDetails -XX:+UseGCLogFileRotation -XX:NumberOfGCLogFiles=2 -XX:GCLogFileSize=20M -XX:+PrintTenuringDistribution -XX:+PrintAdaptiveSizePolicy -XX:+PrintCommandLineFlags -XX:+PrintReferenceGC -XX:+UseG1GC -XX:ParallelGCThreads=12 -XX:MaxGCPauseMillis=20 -XX:GCTimeRatio=19 -XX:G1HeapRegionSize=8m -XX:G1RSetUpdatingPauseTimePercent=5 -XX:MaxTenuringThreshold=5 -XX:+UnlockExperimentalVMOptions -XX:G1NewSizePercent=15 -XX:G1MaxNewSizePercent=50 -XX:InitiatingHeapOccupancyPercent=35"

JAVA_HOME="/opt/jdk1.8.0_191"

JAVA_CMD="$JAVA_HOME/bin/java"

CLOUDSERVER_PID_FILE="$CLOUDSERVER_HOME/pid"


GC_LOG_PATH="$CLOUDSERVER_HOME/logs/$SERVICE_HOME/$POD_NAME"
{ ls $GC_LOG_PATH &>/dev/null || { echo "pod子文件夹不存在，开始创建... ...";mkdir -p $GC_LOG_PATH && echo "创建pod子文件夹成功！" || exit 1; };  }

JAVA_OPTIONS="${APP_PARAM} -Xloggc:$GC_LOG_PATH/gc.log "

JAR_PATH="$CLOUDSERVER_HOME/$SERVICE_HOME/$POD_NAME"

# 启动类
MAIN_CLASS="com.ice.server.IceServerApplication"
echo $MAIN_CLASS

JAR_PARAMS="$JAVA_OPTIONS -Xbootclasspath/a:$SERVICE_HOME/config/$CONF_ENV  -jar $SERVICE_HOME/lib/$APP_JAR_NAME "

PARAMS=" --server.tomcat.max-threads=1000"

RETVAL=0

#检查端口是否被监听方法
function checkport(){
    PID=$1
    num=`netstat -ntpl | grep $PID/ | wc -l`
    print_comm="netstat -ntpl 2>&1 | grep $PID/ " 
    echo "检查端口监听状态，请稍等!" 
    while [[ $num -le 0 ]];
    do
        echo -ne "." 
        sleep 1
        num=`netstat -ntpl | grep $PID/ | wc -l`
        if [ $num -gt 0 ];then
            echo "" 
            echo "端口监听信息如下：" 
            printline= eval "$print_comm" 
            echo $printline
        fi        
    done 

}

#启动服务方法
function start() {
    START_COMM="$JAVA_CMD $JAR_PARAMS $PARAMS &"
    echo "执行启动命令:[$START_COMM]" 
    eval "$START_COMM" 
    RETVAL=$?
    if [ $RETVAL = 0 ]; then
        PID=$!
        echo $PID > "$CLOUDSERVER_PID_FILE" 
        echo "执行启动命令成功！"
        wait $PID
    else
        echo "failure" 
    fi
}

#停止服务方法
function stop() {
    if [ $APP_TYPE != 0 ]; then
        sleep 5
        cd /opt/SpringCloud/logs/${NAME}/  &&  mv ${POD_NAME} ${POD_NAME}_$(date +%Y%m%d)
    fi
    kill `cat "$CLOUDSERVER_PID_FILE"`
    sleep 5
    kill -9 `cat "$CLOUDSERVER_PID_FILE"`
}

case $1 in
    start)
        start
        ;;
    stop)
        stop
        ;;
    restart)
        stop
        start
        ;;        
    *)
        echo "Usage: $0 {start|stop|status|try-restart|restart|force-reload|reload|probe}" 
        exit 1
        ;;

esac

exit $RETVAL
