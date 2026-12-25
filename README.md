# 研究生录取系统 · 本地查询演示

[99源码网 · 项目介绍与运行效果](https://ym.maptoface.com/archives/60459)

用 8 条虚构记录复现一次录取过程中的中间状态。打开学生信息能看到 8 人，切到全部结果只剩 5 人。沿着两个队列找齐其余编号，再用学院统计交叉验证，就能读懂三个页面各自在统计谁。

## 启动环境

本地验证使用 JDK 8、Maven、MySQL 5.7 和 Spring Boot 2.3.4.RELEASE。浏览器页面已包含在应用中。请在隔离的本机环境使用，旧版依赖未做生产环境安全评估。

在项目根目录运行 mysql -u root -p --default-character-set=utf8mb4。在 MySQL 客户端中依次执行下列语句，用独立强密码替换占位符。只使用全新空库和新账号，遇到重名请先停止。

```sql
CREATE DATABASE enroll_demo CHARACTER SET utf8mb4;
USE enroll_demo;
SOURCE schema.sql
SOURCE demo.sql
CREATE USER 'enroll_demo'@'localhost' IDENTIFIED BY 'REPLACE_WITH_LOCAL_PASSWORD';
GRANT SELECT ON enroll_demo.* TO 'enroll_demo'@'localhost';
```

在 PowerShell 中启动。第一项输入刚才设置的数据库密码，第二项设置独立的本次登录密码。

```powershell
$env:SPRING_DATASOURCE_PASSWORD = (Get-Credential -UserName enroll_demo -Message '数据库密码').GetNetworkCredential().Password
$env:DEMO_ADMIN_PASSWORD = (Get-Credential -UserName demo -Message '设置演示密码').GetNetworkCredential().Password
mvn clean package -DskipTests
java -jar target/enroll_system-0.0.1-SNAPSHOT.jar
```

访问 http://127.0.0.1:8080/ ，以 demo 和第二项密码登录。退出用 Ctrl+C，关闭终端以清除本次环境。数据库连接失败先核对 3306、库名和本机用户授权。接口返回 401 时检查登录会话和浏览器 Cookie。

## 跟着截图核对数据

### 1. 概况与计划

t_log 保存操作阶段，当前停在调剂环节。请保持只读，不点击执行、导入或重置。截图里的状态来自预置数据。

![概况](docs/overview.png)

t_department 关联学院，t_major 存专业计划。三个专业计划数分别为 3、2、3，已录数为 2、2、1。

![招生计划](docs/studentPlan.png)

### 2. 逐个核对编号

t_student 有 DEMO01 到 DEMO08 八条样本。这里显示的是志愿信息。

![学生信息](docs/studentInfo.png)

全部结果只取 accepted_type 从 1 到 7 的记录。样本前五条均为 1。

![录取结果](docs/result.png)

DEMO06 和 DEMO07 的状态为 0，仍在调剂队列。

![调剂队列](docs/adjustQueue.png)

DEMO08 的状态为 -1，在退档队列。三组编号没有重复。

![退档队列](docs/exitQueue.png)

### 3. 核对统计分母

示例工学院 4 人，示例理学院 1 人。切换统计维度后总数仍为 5。

![学院人数](docs/countDistribute.png)

成绩区间图也只覆盖这五人。样本很小，不能据此推断分数线。

![成绩区间](docs/gradeDistribute.png)

```sql
SELECT accepted_type, COUNT(*) AS n FROM t_student
GROUP BY accepted_type ORDER BY accepted_type;
-- -1 → 1，0 → 2，1 → 5
```

## 阅读源码与使用边界

从 src/main/resources/mybatis/mapper/StudentMapper.xml 查看查询条件，再沿 src/main/java/org/enroll 下的服务和控制器追踪返回值。ui-source 收录从原项目映射文件恢复的部分 Vue 页面与脚本，供阅读使用，缺少独立构建配置。修改这些文件不会自动更新打包页面。

仅验证本机打包、登录、会话拦截和查询展示。未验证导入导出、录取执行或实际招生规则。只读账号无法执行写操作。请勿录入真实考生信息或直接部署到公网。

自有代码采用 MIT 许可，见 LICENSE。第三方库及原作者署名保留，相关部分依各自许可使用。
