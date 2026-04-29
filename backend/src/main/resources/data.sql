-- ============================================
-- 在线挂号系统 - 初始数据脚本
-- ============================================

USE online_registration;

-- ----------------------------
-- 科室数据
-- ----------------------------
INSERT INTO department (id, name, description) VALUES
(1, '内科', '诊治内科系统常见病、多发病及疑难危重疾病'),
(2, '外科', '开展各类外科手术及术后康复治疗'),
(3, '儿科', '提供0-14岁儿童疾病诊疗及保健服务'),
(4, '妇产科', '提供妇科疾病诊疗、产前检查及分娩服务'),
(5, '眼科', '开展各类眼科疾病诊疗及视力矫正手术');

-- ----------------------------
-- 医生数据
-- ----------------------------
INSERT INTO doctor (id, department_id, name, title, specialty, introduction) VALUES
-- 内科
(1, 1, '张明', '主任医师', '高血压、冠心病、心力衰竭', '从事内科临床工作30余年，对心血管疾病有丰富经验'),
(2, 1, '李华', '副主任医师', '糖尿病、甲状腺疾病', '内分泌疾病诊疗专家，发表SCI论文10余篇'),
(3, 1, '王芳', '主治医师', '呼吸系统疾病、感染性疾病', '擅长肺炎、慢阻肺等呼吸系统疾病诊治'),
-- 外科
(4, 2, '赵强', '主任医师', '肝胆外科、胃肠道肿瘤', '普外科专家，完成各类手术5000余例'),
(5, 2, '刘洋', '副主任医师', '骨科创伤、关节置换', '骨科微创手术带头人'),
(6, 2, '陈静', '主治医师', '甲状腺、乳腺疾病', '擅长甲状腺及乳腺良性恶性肿瘤手术治疗'),
-- 儿科
(7, 3, '周杰', '主任医师', '小儿呼吸、小儿哮喘', '儿科主任，省级儿科重点学科带头人'),
(8, 3, '吴婷', '副主任医师', '新生儿疾病、儿童保健', '新生儿重症监护专家'),
-- 妇产科
(9, 4, '孙丽', '主任医师', '妇科肿瘤、妇科微创手术', '妇科腔镜手术专家，获省级科技进步奖'),
(10, 4, '郑敏', '副主任医师', '产前诊断、高危妊娠管理', '产科主任，对高危妊娠管理有丰富经验'),
-- 眼科
(11, 5, '林峰', '主任医师', '白内障、青光眼', '眼科主任，完成白内障手术超万例'),
(12, 5, '黄蕾', '副主任医师', '近视矫正、眼底病', '视光学科带头人，擅长近视激光手术');

-- ----------------------------
-- 排班数据（未来7天）
-- 使用变量生成从明天开始的日期
-- ----------------------------
-- 为每位医生生成未来7天的上下午号源

-- 内科医生排班
INSERT INTO schedule (doctor_id, schedule_date, time_slot, total_quota, available_quota, status)
SELECT d.id, s.date, s.slot, 15, 15, 'AVAILABLE'
FROM (SELECT 1 AS id UNION SELECT 2 UNION SELECT 3) d
CROSS JOIN (
  SELECT CURDATE() + INTERVAL 1 DAY AS date, 'MORNING' AS slot
  UNION ALL SELECT CURDATE() + INTERVAL 1 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 2 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 2 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 3 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 3 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 4 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 4 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 5 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 5 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 6 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 6 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 7 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 7 DAY, 'AFTERNOON'
) s;

-- 外科医生排班
INSERT INTO schedule (doctor_id, schedule_date, time_slot, total_quota, available_quota, status)
SELECT d.id, s.date, s.slot, 12, 12, 'AVAILABLE'
FROM (SELECT 4 AS id UNION SELECT 5 UNION SELECT 6) d
CROSS JOIN (
  SELECT CURDATE() + INTERVAL 1 DAY AS date, 'MORNING' AS slot
  UNION ALL SELECT CURDATE() + INTERVAL 1 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 2 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 2 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 3 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 3 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 4 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 4 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 5 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 5 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 6 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 6 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 7 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 7 DAY, 'AFTERNOON'
) s;

-- 儿科医生排班
INSERT INTO schedule (doctor_id, schedule_date, time_slot, total_quota, available_quota, status)
SELECT d.id, s.date, s.slot, 10, 10, 'AVAILABLE'
FROM (SELECT 7 AS id UNION SELECT 8) d
CROSS JOIN (
  SELECT CURDATE() + INTERVAL 1 DAY AS date, 'MORNING' AS slot
  UNION ALL SELECT CURDATE() + INTERVAL 1 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 2 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 2 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 3 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 3 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 4 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 4 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 5 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 5 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 6 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 6 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 7 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 7 DAY, 'AFTERNOON'
) s;

-- 妇产科医生排班
INSERT INTO schedule (doctor_id, schedule_date, time_slot, total_quota, available_quota, status)
SELECT d.id, s.date, s.slot, 10, 10, 'AVAILABLE'
FROM (SELECT 9 AS id UNION SELECT 10) d
CROSS JOIN (
  SELECT CURDATE() + INTERVAL 1 DAY AS date, 'MORNING' AS slot
  UNION ALL SELECT CURDATE() + INTERVAL 1 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 2 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 2 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 3 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 3 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 4 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 4 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 5 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 5 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 6 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 6 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 7 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 7 DAY, 'AFTERNOON'
) s;

-- 眼科医生排班
INSERT INTO schedule (doctor_id, schedule_date, time_slot, total_quota, available_quota, status)
SELECT d.id, s.date, s.slot, 15, 15, 'AVAILABLE'
FROM (SELECT 11 AS id UNION SELECT 12) d
CROSS JOIN (
  SELECT CURDATE() + INTERVAL 1 DAY AS date, 'MORNING' AS slot
  UNION ALL SELECT CURDATE() + INTERVAL 1 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 2 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 2 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 3 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 3 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 4 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 4 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 5 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 5 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 6 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 6 DAY, 'AFTERNOON'
  UNION ALL SELECT CURDATE() + INTERVAL 7 DAY, 'MORNING'
  UNION ALL SELECT CURDATE() + INTERVAL 7 DAY, 'AFTERNOON'
) s;
