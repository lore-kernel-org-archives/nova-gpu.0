Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798623469;
	b=u28dNBDofcZ7vhOSX3rpM7nY4uFZqTLz+N7qEgJARujzKMI437j1Bifm6r/osbpi5D5x
	 Fz1lTC/0MZaal+oDcpOW5ZPpOyO0XVum11x4ryLKvK+AbdoDDZryd9c68QVK+MYxRS5uU
	 zCJ7Vh62BHFd8lJnfzFPAS51NaLYV/y4vkMzWqrJ+AP8i+GsxswXkCHOvVr54rAOjWHHy
	 fl6BLPA7LAZRCqOg+mIUi1m6VVyeZOuKH1K4LtGEvwzEvBpY5w6jfq1zd9NIwWNFIr1o0
	 0BbgcLbj2gjPnRaO5CRFXK6SOs0xecJWHhcyAT2das4MRS2je1lZqCBM3K1NIK4nOHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623469;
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
	bh=qgIFUshi0p2hQNgOuMNzIIelhvmVu4DOi7SitiZ8fDI=;
	b=Z8CeF9nD8tK09+aEijHc1rylGYAwy6F7z1hEtOvqt94f5oi7Om9Ak+F5YyLfsFGeFQic
	 MtuILAxQyU+lA8S42j3weQeGqYCyL9uB/RfK8cMjOLJlx4jykqAEn7SDzpSFm2oF4u+VP
	 fL8g5QEsNPtETlIXnZlegq+BaTaCWe0M9ZlEh5p+QcLLT2+JsUTKGRt5FMkbjOw3APu2d
	 gAx0Lk5xBmXQvLfEWpAzqJijNrhY71blUVO9dmWI4gKzqXAKx6day8t+/wKd7FALtVgyL
	 2DDndmOz6VYnEw4JTDmlOe8c4hmdQ+dfCf+zo9zx21vx+fauPKoxMskauGNz57mBeHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Udaepj7f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.36
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013036.outbound.protection.outlook.com [40.93.201.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C09606A685
	for <nova-gpu@lists.linux.dev>; Wed, 30 Dec 2026 09:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C09606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Udaepj7f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pGzWsjmHi+R3PnozYjW+pNVkKcse+Eq4NSpcdfJLI+rhl2bDh7DDfm74DiXTb0Zutfdh4un9F9bhW9fWH2kJfsFwnPcmjsgzwcgeJm8C2GplArO0EjH/hgZCqe2axjl85sqhGflh+BxQVOpmYA9X4lILiIIBR4Fy75iHCU37VqFyRXwI0JqBccQZ+iQ+ltX3AKs8FuQB+hvE27rnq0RJrhh0pGlaVxbaoOREjOLST/7RcPK/+XEkgaFuCqqVUvgBQ6k+DzDmNVQ6dNU7sUARiO//vXQiqPqd09bfNEPhZQl3M7gOGua5bOkI6YoSr0cy8Mqt8vV7WsAaV+Ax3mY8ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qgIFUshi0p2hQNgOuMNzIIelhvmVu4DOi7SitiZ8fDI=;
 b=jtlxBibf03GKYyzcgnpdndsE0JBD2NzCT5crmVN/RWcHv+2CeVMw+/XqjRvEiS9xncBat8mSxlec8+k32Xl11/26jDZzCIt0b6pp4k+2iLlZ/vsc3ah3pCV7biKKX7tesTveAoUj7dCoh9aaKot3NsCbKGSMlDr+qBaun4Nq/HQ91Qw+2fDvwa7CRvbJaJu82FS2JY1ZywC/tH6x93Sc2jw+A5Ap9vAG/AdItEW+DBU8zJC+nI8Ffc/vSTb4VpP6CbglTkNl/Sq0bq2yGDSvOQ0cPhrlAIRrpGhddKf3dZRD1d6KYwIBoXUL87zR8BVm/4sHjQg9B6uUqKYdVVV/6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qgIFUshi0p2hQNgOuMNzIIelhvmVu4DOi7SitiZ8fDI=;
 b=Udaepj7fjx1l5YCMNPRtqfZvxDR8C+W8XPbdb4dBXv3iID8PQwGP+L/bWKlC2C7tB7i6xQx3YIWCnvPtOcXaAS5sD9xZPZyTc4jqutkmOMuLvCES+77IUbaTex630Hu+BtLCSqtszjNPO1LXp79cc7rArw8/mep9G74fRxJZ/RAcKS287cpbkskPAz3Fjp2lwHvcoXZaXsVXzRQgaBrT95rVFOKBhUe6ECtTViApbHCXgahfSB6QjWzRK0svxgvbXTsjsbk/8wgBqbnAljVmSR/Hd1lipqbJ+yQK+Qgiq2XTXb9RLbeDEheA9e9FcZnNnu9q3RSnfCj0IVmJMZ56hw==
Received: from BN8PR04CA0054.namprd04.prod.outlook.com (2603:10b6:408:d4::28)
 by SJ0PR12MB6807.namprd12.prod.outlook.com (2603:10b6:a03:479::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 09:37:40 +0000
Received: from BN3PEPF00022BC1.namprd04.prod.outlook.com
 (2603:10b6:408:d4:cafe::49) by BN8PR04CA0054.outlook.office365.com
 (2603:10b6:408:d4::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 09:37:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BC1.mail.protection.outlook.com (10.167.248.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 09:37:38 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 01:37:25 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 01:37:25 -0800
Received: from inno-dell.home (10.127.8.9) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Wed, 30
 Dec 2026 01:37:19 -0800
From: Zhi Wang <zhiw@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>
CC: <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, Zhi Wang
	<zhiw@nvidia.com>
Subject: [PATCH v2] gpu: nova-core: wait for FSP to become idle before sending a command
Date: Wed, 30 Dec 2026 11:37:17 +0200
Message-ID: <20261230093717.210513-1-zhiw@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC1:EE_|SJ0PR12MB6807:EE_
X-MS-Office365-Filtering-Correlation-Id: 34cd7122-3d9f-4dd3-5f98-08df66588b4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|261223233116899003|82310400026|18002099003|10067099003|261009223027099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	J2VI2oJ28u557Re4Fto2ktBMTn1ZF2bjV2Z2waQQPskFMDhoIgvTEpGQoWOTV4UCZaWmleqeP91mEQhn4zFoYjaXz/WNaJBvfbJkktYZ+oL3luqaJ8l1U4KzozfObqYVkrftwwLYPtt+vEn1ea4GoRQYYVebrzq0wPojB3k3oW8k/ZEV2EhIhNHsvWGw/VCrwWOCS0gPBNePdOevvd8Y4FvHde7OgTcu9Lk4RN7jr+VQojTaVh6N+lxLOPwgv9BscK/xL9M69mgbGoG1KS8a2XRtG4jM/iDDHHwnx37mvInXeWKSEzrIQ7k32XVbv6khbFkfwNcvBjnSzeH87cmnCfWB1m3oF8jrNv7OZLie7wuVcATyR1MNOEea3APTklP1ahQtky13RZzuXePWb64yQWaAoW0RgCpiToqWoabwyI5XsG1Ev9WDdlmy7ThXfB8pKEU/e4jaAmvG3IisyhSnofJrCva4KXS/vAYFiBHXDQgIkNOVyRL7WzEJUu3XyHOual/gXbTIkcEeolcTFT/zHUiXWQawZOheTHTyVT1WoIQpwqJ3vIeqMXUBXjBEFYiXA31Pmg5sTpOb9inWl9nR9GxDD0OzyZp+ocvq/UceRG7ZfQLIlvqbAwV0Ac8nTCeIGOb4aeKxjLorQ0ZOHSTufslfGyNiPPjCKrAUHIRhtEje+OBPBYH6gXPTGjbYUtk+TP0A1SNlCC0iAFVUW5YvCg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(261223233116899003)(82310400026)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yycp3Rpf6BqlNoe3/7JUamaKTmLb1QzQ9NtcqFAwZnduT/u6ljzfrfByxPUJobKKZp/WUkt6VcTghMPrNt3I6tDm4rg/Ce9QI4AMEXxyCYljxWFSL1dBXYOJsZL9IJSpkrs+CxvbKk+eBNEmdWdzCe6Q72XWIcd0JuP2+AL5ldOMkkeXl1+YL3HYxrzdam3Xt0qSOrHAK1K0QjawjXNHCry0X2zmxHnbUEeDQGt8+fWB9wZcCv2AIU8U19j5DkhvI7daGumG8u5Vf2z0AMiloIv54uTtn4wABa8Ok7+bDDuZcAj5z3F/MaOKEHnp+WG1cBDfJ5c/rbiQA1DeL+/xcCp3YyE29y+iIdFPEjbY6jdoqpmCZU1DTmrB1xZnfpXVIogcpCeZ+etlsOmr1dHxfw+QZR9duGOR7iVKewhpN1VWP7aFI8DxjJmBtO8ATryV
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:37:38.8291
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34cd7122-3d9f-4dd3-5f98-08df66588b4c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6807

FSP may still be busy after the driver has consumed the response to the
previous command. In this case, the message queue is empty while the
command queue still has HEAD != TAIL.

Writing the next command to the shared EMEM at this point can race with FSP
finishing the previous command. With the clock boost series [1], nova-core
sends CapsQuery during probe, reads the response and sends the PRC command
(ReadVgpuMode) without checking whether FSP has emptied the command queue.
On my GB202, this always causes the PRC command to fail with error 0x202
when loading nova-core.

Wait for both the queues to become empty before writing the next command to
EMEM, as OpenRM does.

Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Alexandre Courbot <acourbot@nvidia.com>
Fixes: ab42c32347ef ("gpu: nova-core: Hopper/Blackwell: add FSP message infrastructure")
Link: https://lore.kernel.org/20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com/ [1]
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
---
Changes in v2
- Rebase onto latest drm-rust-next.
- Add the Fixes tag.
- Document is_idle(), the queue invariants and the send timeout.
- Log send errors in send_sync_fsp().

v1: https://lore.kernel.org/nova-gpu/20261229090952.3742729-1-zhiw@nvidia.com/

 drivers/gpu/nova-core/falcon/fsp.rs | 22 ++++++++++++++++++++++
 drivers/gpu/nova-core/fsp.rs        |  4 +++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/falcon/fsp.rs b/drivers/gpu/nova-core/falcon/fsp.rs
index 1296f8588eb3..d7030fc0b9ee 100644
--- a/drivers/gpu/nova-core/falcon/fsp.rs
+++ b/drivers/gpu/nova-core/falcon/fsp.rs
@@ -130,13 +130,35 @@ fn poll_msgq(&self) -> Result<u32> {
         }
     }
 
+    /// Returns whether the command and message queues on channel 0 are both empty.
+    fn is_idle(&self) -> bool {
+        // Only one command is outstanding at a time. Once the host has
+        // consumed the response, each queue can only transition from
+        // non-empty to empty until the next command is submitted.
+        // Therefore, the queue pointers need not be read atomically.
+        let cmd_head = self.bar.read(regs::NV_PFSP_QUEUE_HEAD::at(0)).address();
+        let cmd_tail = self.bar.read(regs::NV_PFSP_QUEUE_TAIL::at(0)).address();
+        let msg_head = self.bar.read(regs::NV_PFSP_MSGQ_HEAD::at(0)).val();
+        let msg_tail = self.bar.read(regs::NV_PFSP_MSGQ_TAIL::at(0)).val();
+
+        cmd_head == cmd_tail && msg_head == msg_tail
+    }
+
     /// Writes `packet` to FSP EMEM and updates the queue pointers to notify FSP.
+    /// Waits for both queues to become empty before writing `packet`. Returns `ETIMEDOUT` if
+    /// either queue remains busy.
     ///
     /// Returns `EINVAL` if `packet` is empty or its length is not 4-byte aligned.
     pub(crate) fn send_msg(&mut self, packet: &[u8]) -> Result {
         if packet.is_empty() {
             return Err(EINVAL);
         }
+        read_poll_timeout(
+            || Ok(self.is_idle()),
+            |&idle| idle,
+            Delta::from_micros(100),
+            Delta::from_millis(FSP_MSG_TIMEOUT_MS),
+        )?;
 
         self.write_emem(packet)?;
 
diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
index f4581eaca36f..34a74a2a66be 100644
--- a/drivers/gpu/nova-core/fsp.rs
+++ b/drivers/gpu/nova-core/fsp.rs
@@ -450,7 +450,9 @@ fn send_sync_fsp<M>(&mut self, dev: &device::Device, msg: &M) -> Result<KVec<u8>
     where
         M: MessageToFsp,
     {
-        self.falcon.send_msg(msg.as_bytes())?;
+        self.falcon.send_msg(msg.as_bytes()).inspect_err(|e| {
+            dev_err!(dev, "FSP send error: {:?}\n", e);
+        })?;
 
         let response_buf = self.falcon.recv_msg().inspect_err(|e| {
             dev_err!(dev, "FSP response error: {:?}\n", e);
-- 
2.56.1

