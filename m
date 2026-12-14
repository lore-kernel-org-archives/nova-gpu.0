Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290727;
	b=0bLdsl61Z4wNEUhjgQsdCrPbLiSdImJjJG7LTpILVyvqQJuAUoAPoJZIDCt2oQPST+Wn
	 cY9uvQGNfcF1Qt62fAZO3y4D/0jd4SHQf81B8bYP7DyroxicDFz84LM30IkyotqTSi6W0
	 CUMkobIWBAKs3nGJA9fkf1EPYHsH1bvkMeD1cM3XJguHehWt4KZgPcB4dpH8o999lnPFc
	 U7jc8J4f6xAqqDas7P4m5CdOUmNkRUFuWeAXNftXN66wXneTCRvQC1iwg6lj9zi85NIEe
	 RF0bu2oSt9/yHUerWt6ItphesTVDAINT/bXGsOB2TXn4BPX9/971PbAXcHUAO8qLIgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290727;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-NVConfidentiality:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=Zz42lJxqZYitItk3Ite4C4qfbNIEgDOaVsB/hgIQ3yI=;
	b=Q4BKVOUR52YEgL5xvPy2A9aQF85okSNsPMig85PZZRGarNhFwfEJBYRctEIBGyqtqRcF
	 fs7F74J/9vGGJcjNBENZvjWUk5p4/ltAEIX1W+fOKUFM2HHw1yAB5tFseGxhQLLCm6DtI
	 o14KSerLmawPH9yo9IK0vbG7Jglxo+dTGuRWEg2je1ztMt9iImX0uALmNCA6adycMZKE0
	 LkvpJH5cA7e0685EIqY0v51rQKeTG+NTmaz9k3mJfBSYY2Qr//yvIvO0cVMsd0+1noUPS
	 JMlw5M4lJbUuznEh6U5dK9CR6jX1yuJDaXtujHeKeYIhZhePHOYOlGAth0XH/3DftIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PbjSyEyr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.3
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012003.outbound.protection.outlook.com [40.107.200.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4E3606A31D
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 23:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PbjSyEyr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GV8Rr/5V+WksBiRm3lq2LhkhnqsFD8Na1AGTC7OsA8MYt8QmetfHvmfU1o4Ci/vwzEEJShM8zq8KGkOT4ZzksJaV33FGgqHVR9XJzjHt/vD4ZXrmPTgzWWOrPY4a/svz4JUizQ6bLJpZMfWAPtPF4g4vjZVtZdBfrInRrsHEKued21jN+IcCJNu6V7k7XBge4p1SMSa8xPfIlfMPDR+GkKk3ZuAZoOkpY4oxj8BcKnNve6FMHufoCd3/HSB9eYULvmTf4JEYuuZPockD3Jp9t4bWEjFlqN70bEizyrL9FoVzhyjoYjwkCUZEYgFxJ7Oe+Y3BjdPDb/2WxznYUVpG7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zz42lJxqZYitItk3Ite4C4qfbNIEgDOaVsB/hgIQ3yI=;
 b=KE3h7R3tKh42s4MfD2rHBYtSXoPqzP0qJ2gLj4o0EWuAV5TGTb2/A81zdA+3K69SiHtMkfNNdOovKJ48MavBl7aHuq+ew0hqnihbsg/TRds/GfcZ1tIY2dx6krfgEHSK5k0+8sMAw0WR2l+BdhCpM6fbscVhoMinL9hzUh6faJgkxybtIPPwcpiem8QBqAad23gZb/O+2kejxKIhmC2Sh0vv6XCRbVBcERLdQxhK7mb6C29jZ0gtJlfChyvYql3p+yve/6Z219JlTChPWv724mulMzdFOUSpdpQIT6T05vvFQN040cMRlEYZBP/SipFrwQSJqknwkpJU7GMqaRU1bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zz42lJxqZYitItk3Ite4C4qfbNIEgDOaVsB/hgIQ3yI=;
 b=PbjSyEyrX/A8OXwFsLqqDBew5cAcCe4dcgO81M9LBNhhf+XG70or0F8PLrZP/TxIbRKw0x2ZoEUhWYani1nIaDESXsu5aM5t4/mPD1fpoK0Qsyu0PUc+pDiebza+mYQz8ZFLnnIsfG+a9Jg2+9YIgFGwTVMveaWeEcS6p8r7YSLaF0uP9Y64ZQJRnu7XKY0oD66fmeNT99V36hg15L1uVvS4PWq0JFfELzLx6Wdh+w2Jiimz7SfC0M2u9mbXa4IY1SJ9/bCIOrlOM/3971UFx4LSriDThwrdbFThD1w4R5QTwOu9sM9OH04lV7btRQc9QrsjfQ6DWh/tPUEVVCIV4A==
Received: from PH8PR07CA0043.namprd07.prod.outlook.com (2603:10b6:510:2cf::28)
 by LV2PR12MB5774.namprd12.prod.outlook.com (2603:10b6:408:17a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 23:25:21 +0000
Received: from MW3PEPF00001658.namprd21.prod.outlook.com
 (2603:10b6:510:2cf:cafe::68) by PH8PR07CA0043.outlook.office365.com
 (2603:10b6:510:2cf::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 23:25:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MW3PEPF00001658.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Mon, 14 Dec 2026 23:25:20 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 15:24:58 -0800
Received: from ttabi.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 15:24:57 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
	<nova-gpu@lists.linux.dev>
Subject: [RFC PATCH 2/4] gpu: nova-core: hold the API handle in a NovaCore field
Date: Mon, 14 Dec 2026 17:23:58 -0600
Message-ID: <20261214232400.2459837-3-ttabi@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214232400.2459837-1-ttabi@nvidia.com>
References: <20261214232400.2459837-1-ttabi@nvidia.com>
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-NVConfidentiality: public
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001658:EE_|LV2PR12MB5774:EE_
X-MS-Office365-Filtering-Correlation-Id: 631f9db5-c74d-4598-89aa-08df5a39856c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|11062099010|10067099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261028144727099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|7136999003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	yr/Ke4iyIR7GkvHGPY5Vndz3AKAi/IoRW2TGI4ttLkntMnUGGVqG4NyDMitXyaPd5V8T+hQ0PKYVDH0ds7Ny1bu9a6Yjt1Nz/30q1qBkJ2i2QtDaoOR3c4YkiYVIv1sT3qUWDtWgptpSMZ8vaT9l3Wfw2cDk/U0y0AkIG8f1rfYLN+JdiJqI8gnrY88euNeH0lRlPBSWIIxF7IWZYUF9IYTn6sivFZqFf9YUWTS3/gq9si8771TPuyvNdL9L+VX0rIGppHllhBWMYaHANQZsyZlm4dw/dPuuOVBLS5tidSHHc/ZxjfagggmXqMGZtBYk3FA5z+EhBUVr//Phri3cX2EZ0zomtTNs50uKkuhY9DAkYvP0BILmtoe4VjzVW+2o3eGYc0ihuv1HExstJ5RrZsndUwXVnB3mDj+954dwSSlJchkeo9A9bhwR7zzFkfkwftDIsXy1JOM/rLnN4wT6tix7MWWn0USNpDuJ17pOxK/269kewuCWRm7cZGNeONbM8Uc7BzNw/IqUveAjRtFIQlBR0zAM6Gj6foQ3GORpkq4NGqjE4iKsxB02FG5F/W+E6R5NKhqQG4DpK6zm/1r7tYM6dhA9vNnr40KEgSh6DCIN/FtgHPPFg5cANN/VFVQmK1+NdTLw4cIZLChua6rnFEX4CfbuCm40T4um1OAdpZ0=
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(11062099010)(10067099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(7136999003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	eGSdeLSOGvzgI14EdYhTAi4w1BKPXiCdZsPUGzYJE6xB6jkG4AMx2j62NoXFQoowSMIGY52p1bJaAX3+3jo1b9Sh7KjPuHuLeYN3DL+jvX9LhVxaMcTPinPw6j+9kF4lzMtAzNac+WgL/S60dQISwz35bZrW8/r4lOWJ7FyWfWdnUqlWBzx8NyXl7tCyqkle8Y9gJntKy31//d73nqNXTe8ZI+z88uokcqRPWVOYg5+2Tgm5+md32sbpCeTmPXmYP3K02LwvWepNeeGPFxVy6QPRmzMJOWKhKaMjj4buBp3lRWwQZr/rvYIn9VggxSxOgz03PxY9S4/hjSkaOEaxrWhSIwINTfzaJmUSgV6ZWQwDeWFR5oT5L65B4BXgkfzUAKk8Y6+UK6yqpec+ZurrR8CJO1BXpE/WD/oDbW9Zv+VSjFwn4ugbpSHDXRITlo5x
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:25:20.7046
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 631f9db5-c74d-4598-89aa-08df5a39856c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW3PEPF00001658.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5774

Add NovaCoreApi as a field to NovaCoreDriver, so that things other
than the auxbus registration can access it.

NovaCoreApi was built inline as an argument to the auxiliary
registration, which owns the only copy.  Nothing else could refer to
it, because the registration keeps its copy in the auxiliary device's
registration data, reachable only through the registration_data_with
closure.

This change is a prerequisite for the revocable "gpu gate" later in
this series.  The gate will allow other interfaces (e.g. an ioctl)
to also hold access the GPU.

No functional change.

Signed-off-by: Timur Tabi <ttabi@nvidia.com>
---
 drivers/gpu/nova-core/driver.rs | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index 560a70c4f5a7..8f7914d9269f 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -34,6 +34,8 @@
 pub(crate) struct NovaCore<'bound> {
     #[allow(clippy::type_complexity)]
     _reg: auxiliary::Registration<'bound, ForLt!(NovaCoreApi<'_>)>,
+    /// The handle registered above, kept here so that it has a stable address.
+    api: NovaCoreApi<'bound>,
     #[pin]
     pub(crate) gpu: Gpu<'bound>,
     bar: pci::Bar<'bound, BAR0_SIZE>,
@@ -142,17 +144,20 @@ fn probe<'bound>(
                 Ok(())
             }),
 
-            _reg: {
+            api: NovaCoreApi {
                 // TODO: Use `&gpu` self-referential pin-init syntax once available.
                 //
                 // SAFETY: `gpu` is initialized before this expression is evaluated
                 // (`try_pin_init!()` initializes fields in initializer order), lives at
-                // a pinned stable address, and is dropped after `_reg` (struct field
+                // a pinned stable address, and is dropped after `api` (struct field
                 // drop order).
-                let gpu = unsafe {
-                    Pin::new_unchecked(&*core::ptr::from_ref(gpu.as_ref().get_ref()))
-                };
+                gpu: unsafe {
+                    Pin::new_unchecked(&*core::ptr::from_ref(&*gpu))
+                },
+                pdev,
+            },
 
+            _reg: {
                 // SAFETY: `NovaCore` is dropped when the device is unbound;
                 // i.e. `mem::forget()` is never called on it.
                 unsafe {
@@ -164,7 +169,10 @@ fn probe<'bound>(
                         // never recycles IDs.
                         AUXILIARY_ID_COUNTER.fetch_add(1, Relaxed),
                         crate::MODULE_NAME,
-                        NovaCoreApi { gpu, pdev },
+                        NovaCoreApi {
+                            gpu: api.gpu,
+                            pdev: api.pdev,
+                        },
                     )?
                 }
             },
-- 
2.54.0

