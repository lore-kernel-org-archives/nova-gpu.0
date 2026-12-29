Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798535416;
	b=ZxE35mOJzhXyJKw0eGlnvcCsgjAE99KQoMnD3ReIye7r1EiwcbMi0G6DctFYy6lbRZJN
	 N1BwhDa9PXEXM2IhKvh9XwbHyB+TjeXtb5Xd0X+NDPEV4yqQ/GyfNst2P+zcqfWbuv9zI
	 08tyl17Asokt+pvoo9r3+3GerR65MOw2INUe2jabJhCqNZovudcP6cpThrw0uhAZjUtjw
	 mLX8jsWXjju58JbJLz5o3alMa46eGmrijFVQXfNQNnQM/bQEycOZ4tlGfAoH0Qi1KUX+K
	 Bd0mP2gZa72abHVhIPh6HTMyi+M2GrwI6d69BzC3UeKWg489qmJa5PQpyvJfHCuH/0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535416;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=InsJYRxZeb0rkso+2QgW2wf3niSIZGluvev59f7+kvQ=;
	b=Hw+AKREF5yOFdqquYN2uEfvQEqoEhUjtDxkLWZpo7WMn8YSCMhoIY/SzkeLSt+NQ8l1k
	 sbEabJkmbCdre+JUuATAuWtE1RsUiX9Sh+AcP+HqRScE6dVLXCl/1FQG3j26FbZmjsAWs
	 r8nZf0eghNwgNZbjkM/swpazWWX6Cwxf981PnpZzuVHMS/P2tNYo3r27hQhD4pkN1Iw01
	 v8iQP/veHoKK/UC0Rj1QOVl92jmUoSzFXeyHlC4/jslU1mA40G3ZM2e0OatPDZF+u9aNr
	 IKEELw60IgPGLhUYoizJzXbZ5KdlxsjUhN00KBeXFUAnTWnHLjnxA8g2UUM3vsNEECg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B62OeGvQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.27
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012027.outbound.protection.outlook.com [40.107.200.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B338F606A682
	for <nova-gpu@lists.linux.dev>; Tue, 29 Dec 2026 09:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B338F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B62OeGvQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MmKpU+NMnx+J3nf8m5ZYcwnxTuyeMvZKVc7LHmjLSAEzo+hdaccmNdJ0RIwXf1kdUsj5CAsxLQjtmN3xdz3q/RpBebsnSakPI/PIdRtixjAGtwuSNtC1p2wp8wE90IsMExmRKOTyvRwB6oIf6JFwv/QAxd2e+oOVA7INjizGSwL9//k0yBgfaebCyeanphLLfJcA0qyIb4keE80atQJCJM8zAP73Na9CQvhVyqAJQN9vB4S50b2wY3J1hcg/Q0slJksHZBjtZcSt10mm4ZqeW8sLO0CEa9s99EvzVtLqABf6uggn0NYAujVtF+XY3c0vk37JsxtwBHvQOc7oytAMtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=InsJYRxZeb0rkso+2QgW2wf3niSIZGluvev59f7+kvQ=;
 b=Q1ih5eqd3XiJIqVEL/AEYjtjFiJuVut2QdmuUyqTy5phqYtY2ARxeD2Z9yxme9Xf466lXDF88b6CKW4RiTKC/uCiiI3tcowjM4mv/5kkqHhRTa0I9/tL1nkiMFKvLQTh/9R5T8uotK1UBkqUg0DuJCX2mKO+IcKFTRGCsXrsoBVVjd/t1rCoMO7ufJimABImrk5fVLImSK+WuuG5GZMXdM7qG1N9ta9UcUjD0Hi5t1BZUDqZGInGXuOPyl0pFc6L+W2fPd21mkN+xeuau561rk9MgPNHlo7KchBijI4m80MxnUrncCpBQ7DxnYN/L0YPx0oRkHQVxKNYn60jkeiILQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=InsJYRxZeb0rkso+2QgW2wf3niSIZGluvev59f7+kvQ=;
 b=B62OeGvQOO3oREmLDBcw9LDZKqfKuyVXzxhFt42X6dwA5FfitKiYafbye5an8fb2zneeOWKNA/c4POcBtGF2c3FeYXCwenutM4qDAP1c6v8GXE9tMRnuc2jehvOgTgTi0aDRvYUW3hacaaESGCbXdS0CgQFT1YRaAVuwrvHuY1K43/Pr0WV7yyJXwCWWecm7DmBdJFXkXhmWzhZRzohdfDsVQnBa1WIvl+V7GvHUDcsnflpK1N8JWFTLda94pC4DDUsK1/xBIZJj02QUhrjTQ3iDF/O1o+EBPnJjpBLqKwew2WO5J2hF0ix3/HbzUt98JrxJgQVktc/ofD0zmMwF0A==
Received: from PH7PR02CA0020.namprd02.prod.outlook.com (2603:10b6:510:33d::28)
 by SA1PR12MB999108.namprd12.prod.outlook.com (2603:10b6:806:4a2::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 09:10:10 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:510:33d:cafe::8) by PH7PR02CA0020.outlook.office365.com
 (2603:10b6:510:33d::28) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend
 Transport; Tue, 29 Dec 2026 09:10:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 09:10:10 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 01:10:00 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 01:10:00 -0800
Received: from inno-dell.home (10.127.8.9) by mail.nvidia.com (10.126.190.181)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Tue, 29
 Dec 2026 01:09:54 -0800
From: Zhi Wang <zhiw@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>
CC: <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, Zhi Wang
	<zhiw@nvidia.com>
Subject: [PATCH] gpu: nova-core: wait for FSP to become idle before sending a command
Date: Tue, 29 Dec 2026 11:09:52 +0200
Message-ID: <20261229090952.3742729-1-zhiw@nvidia.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|SA1PR12MB999108:EE_
X-MS-Office365-Filtering-Correlation-Id: d0991d64-94a0-4246-90ec-08df658b8a2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|261223233116899003|7416014|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|261026121527099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dQAQmrBL6psSRwhjLlaTR/ZQ+q0T1fKZEzf8OT8eLMNuVHQ/K1crlqLu7tuYw4MQyS9H9SAefbPFAhKPQq8eW0mAdTMEjenKDCjwWr7GUVejK/HJnpFmCexbEvScoZpOxWdCSYzWKGSNknUDdNQ0H7LaN9DMjH9HzBGkwzAMci3MK9tHBpFED3ilmnqhoqf8zDf8LwOGMG79StFCQ0IyFdnn+oDIxTnSXpkoOZHk3KAZf2MyQJAYh4Qjt4d29ROFEmVDcj4IN/CHJib/sTArwWuSfoe4W/FVvslsw7q8wuksQgduCC9yzMAPg2dKcrm+LOqdTZj9gtQl8GWQb+dZUfRh4fwe0xgOeiwxmYUoBQj71QOzyRihJdQQkFac0JmMWjTQjONCKGV7HIEJvzsIvkY9HGDMIsBp/gez1iI+cICrgtE1shTj/EkaoxonIxcbRQZL166pmT1qggYAI6a6bnkV1r5wek30gHQykkqpKPjA8Wf9jAX+sxekaNq+7NhhUPLcbXVKse36zzTGy/7gKin4iRZUMA0jdSb2Sq/lQeLNPLLbQ4NmFPTo2dY2CB3gv+9NLztaotVdS0j03C2/NKCHlcOyi3fEjNMG4hZJiwh5SVf/M93bp9Ar3JVP5hshFFPwwUo7iISzKtWn66TTUFrqGoiKnC3ggBd91lxgMzi/K0JHCIk64u4pH0foYgJEGNEHTFAxjAaajDA8Q33aaA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(7416014)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(261026121527099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mziypH1BT116u/n1eS5r5K+QjzpyTqEEoFQo0ES2yx0VMMLFEBvwLZ6/bUG6buV5Z+myxlLkI6Q5f6gnKAl+4LuN60KJ43yQWXjXeQFBXgD2Sswwq3fVP25zaf4y99a0ZBknNM8IwvCDgXJcfOrfO0Xai/3eyepn5OHtOPSwSpaJAF2FFvrpfSr07J4TkLIFAFrN6ruoNIhXwLGGFjbDb3zrJWYgmBx+crT7NJXoNp2tCg3dI7CS/4VcpzGskyH7serbKpX/aOO2mNAnQFedk9xzoK1So3tDHFXoVxB/6mooI/cqkzRXuXfc3ELbilqS8N3XMSzSKOJ7qrW5tm5sqyJ3LvEEUM5a96ggd+Uk+pypTt3BxdohQ3oT62JI8Jm2DQcdtdtIC2oy29Ss/Io+c9Q03YGflMiBffjKDsPqowPKAp0a2v/jL+Jk9oFBgpkO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 09:10:10.2162
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d0991d64-94a0-4246-90ec-08df658b8a2e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999108

FSP may still be busy after the driver has consumed the response to the
previous command. In this case, the message queue is empty while the
command queue still has HEAD != TAIL.

Writing the next command to the shared EMEM at this point can race with FSP
finishing the previous command. On my GB202, this always causes PRC command
(ReadVgpuMode) after CapsQuery to fail with error 0x202.

Wait for both the queues to become empty before writing the next command to
EMEM, as OpenRM does.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
---
 drivers/gpu/nova-core/falcon/fsp.rs | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/nova-core/falcon/fsp.rs b/drivers/gpu/nova-core/falcon/fsp.rs
index 8e1236ae83e8..058657eaa4d8 100644
--- a/drivers/gpu/nova-core/falcon/fsp.rs
+++ b/drivers/gpu/nova-core/falcon/fsp.rs
@@ -140,6 +140,15 @@ fn poll_msgq(&self) -> Result<u32> {
         }
     }
 
+    fn is_idle(&self) -> bool {
+        let cmd_head = self.bar.read(regs::NV_PFSP_QUEUE_HEAD::at(0)).address();
+        let cmd_tail = self.bar.read(regs::NV_PFSP_QUEUE_TAIL::at(0)).address();
+        let msg_head = self.bar.read(regs::NV_PFSP_MSGQ_HEAD::at(0)).val();
+        let msg_tail = self.bar.read(regs::NV_PFSP_MSGQ_TAIL::at(0)).val();
+
+        cmd_head == cmd_tail && msg_head == msg_tail
+    }
+
     /// Writes `packet` to FSP EMEM and updates the queue pointers to notify FSP.
     ///
     /// Trailing bytes shorter than a 32-bit word are zero-padded in EMEM.
@@ -154,6 +163,13 @@ pub(crate) fn send_msg(&mut self, packet: &[u8]) -> Result {
         // Update queue pointers. TAIL points at the last DWORD written.
         let tail_offset = u32::try_from(padded_len - 4).map_err(|_| EINVAL)?;
 
+        read_poll_timeout(
+            || Ok(self.is_idle()),
+            |&idle| idle,
+            Delta::from_micros(100),
+            Delta::from_millis(FSP_MSG_TIMEOUT_MS),
+        )?;
+
         self.write_emem(packet);
 
         self.bar.write(
-- 
2.56.1

