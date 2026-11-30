Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067695;
	b=GyrWoUrmvRmjsjbbMXHB7lnKteo2znot8Mk0gL6VbMVvvra0YuNVZLv8O2SDSFFZC4Rj
	 1/Gdy2pio0ZuqYcip/0HVLnVaJKxxMPVZrh6ITXXeMMwQFV/LwchtEtyyGN+qeagnSZ9v
	 wkzmzUHrAGMMndH/o0FaBE1ylz76LpT2LucuElZkpmnY6noB2bQDVTIjBrJ9wD1BelreO
	 IZK20jxDji8xsyk1203W88ygL1AOBf5m91w3d3fzTe9TDx/0CKQFepRgvf3E42+FB0W1/
	 /NDYEHGSmnOqw3UpE/lO3Lncmi5frZAudnuJ6/qyV4FxTUH5fhh4CcbPvT6fgP7g8vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067695;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5p4zB1zztkanJg/d/me5Vb7eESnSwg5y0MyTB7L9/nk=;
	b=vXtnzQDeRZyIa0vf0N67j6xzcuWZQ3Je/gmQehO6Fs/z4/eeNpn0McgZvT9ibT9NmIYp
	 6zdhMTDuVvcZ2dveSuZCigs6GYYtyxIQ9lm1aswadeDPJZmW63x33O+UdCbADUSVK9cGJ
	 NnvInKccsCF1t1SO5kBgNgAeabBiwcczfe4iru5NtyIllijKed5qZisi4w1nmdo1MDgph
	 piKjXY+lVGprT8elR9noJUm+NNBs9QQ3ezgfpB0zC8/xCYfccy6izJ8qjqyaMMJaWovMW
	 UyDzkO8YtyPZhihszl39p4i4+wy5fUJJy8DcE+1NtYY9zZOs2w17hVdenbrkpUaz78Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LBier3sn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.46
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010046.outbound.protection.outlook.com [52.101.61.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01338606A320
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 19:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01338606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LBier3sn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dxS9b6b/trFGiNrzIBUPjoPq+0CVoCjdxCTFLv5Lxe1+yKnJdoeW+PywWmsk7k6gRXa1KTfeU9ZC4fuwRmhULRUuY6Qlt3NMV/nPMSSSuRD81ugqQ4cUQcj48A9PSVh8SV/adov4HACOiKO3ue8osRFxMny9j67kOSpRNGB8Ik29JuyFEvTrckIvkIe7sVRRsC40ShbfBW95RB/eBFnNyNQNP+1NPbPzEsiynlMruZtcTqzy+psu7YktJlRls58WzkV8GJaDEYIbyFWrYBY26gOEEuW4O+6fsHcBxDb/o1m+qouGGJdPkaj71NgZ+FXenNFoOGGJvAc+Mf5y4GiDFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5p4zB1zztkanJg/d/me5Vb7eESnSwg5y0MyTB7L9/nk=;
 b=v9hTDWpm1ddH6SwW+ahJ4cn0c95CUe/VeCE93rEuKMPsFyabS39UzaHvK1GGHZvKXclW7neE0EuZP+Irsq00fH7o5NtLoSGxaXM5KD+JDYRV0rIxsCLz98GxuRY63a+h3QhWxHWlIk3v7yGR50lxD7Tk58bsN0QMdWWt2q8BxFZdMQar5xHDmjyHjI6DkcumxVW11IaePoiVNsppuHy+MrwSfbpFSzFBow+RIdclxbDGCY4Hsanx7lLT/trvHclbyZz1Rsd5BKz4R3QixMcyaFjoSe/NwRWXQdR4VxcWR6tK9H397E6k4HBkSQXF1Yla36LO/vxaVZL+JxuSQthEQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5p4zB1zztkanJg/d/me5Vb7eESnSwg5y0MyTB7L9/nk=;
 b=LBier3sn6dYl5qFXqyBNbIL+3RF/mYwaaqA7Ip1vWQx69M4SkXUNe+x+VW4h8LuOdqPbznBX2qHTq+5NV0beXmFHwulUmuL1fHOCsEJ8MJdR0AC7s7sqdz36F41UtkPRoPpCid7FW3m0l2u/pm51Tz60vLw1PPOePSbek8rDjZt9/JRf5kaPDpBQ8mlLbTZOCf82mPV9moMOK82Tc+ktwnau4Ikpu462WnKZg/CB2c9vgaMptXpENrJrGl0agcu5WO2ejonLP9ktKWIghpKTCeTEHwO6SVxlrmY0p3ndO3nfIxJV+nkRghwZRnw7Qlr4ZZ56VqpVCQVdVJskuSRCwA==
Received: from CH0PR04CA0010.namprd04.prod.outlook.com (2603:10b6:610:76::15)
 by CH3PR12MB9315.namprd12.prod.outlook.com (2603:10b6:610:1cf::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:41:29 +0000
Received: from IA0PEPF00000040.namprd04.prod.outlook.com
 (2603:10b6:610:76:cafe::2b) by CH0PR04CA0010.outlook.office365.com
 (2603:10b6:610:76::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 19:41:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF00000040.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 19:41:28 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:40:59 -0800
Received: from ubuntu (10.126.231.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:40:58 -0800
From: Timur Tabi <ttabi@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>, John Hubbard
	<jhubbard@nvidia.com>, <nova-gpu@lists.linux.dev>
Subject: [PATCH v5 1/7] gpu: nova-core: add Tlv.get_u64
Date: Mon, 30 Nov 2026 13:40:39 -0600
Message-ID: <20261130194045.358943-2-ttabi@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130194045.358943-1-ttabi@nvidia.com>
References: <20261130194045.358943-1-ttabi@nvidia.com>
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
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000040:EE_|CH3PR12MB9315:EE_
X-MS-Office365-Filtering-Correlation-Id: 48922735-cffb-489f-6f63-08df4f19ed9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261021121427099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Gegca31ySAR18f8E0x0oAculRN66bPvZTXrmVs/cefeRNhI2EF5fM0iiVi08P6LwpXwJHsRgbMWhHIEURqwNmwzBar5/++G6prDyPworn6Nr8DR/ADpdjGx8O5asFk+oCTxLDuK6ruJ4DZPnzmPp9iSMRpx5D/jua2TzmU41XEsBdVhMaLVk8p5XJqTHxMb1iYj5eiUeRJmJWkv3T1T6cBmzsBDyYOX2s/8Dz+NRErG4SrzEyWnbQr5et/xcXxDzAyoWjWo9ohC6ctKWt7EHAI6c5FDUVey5oCYrVpUSGZcVc29YS+6SYDKyOJKMopz8mGAnukjzCKxYVrzeGgcNiAVJbgQzdpMSDsZN9TfkzFN12N8FNZp4be084YB890AyxEyQqz/KMndctPUcZEgYnSn0C/8Yo4d3kq6DX+TB2e+NdtBF8MeZbFJaCoVFlXEmTn6YnLaY76439R1a7yynwlv0PIW8Z5ZiBUZrrdCiDYULQDMwcPZgB0+G48dvX2/0cA84NmLhjOBLjjSvg8e8rjH1Afcg46KZjokNoguWWwGXvyTFKez0uPVWOoIC2ufE76RNhFW7RTwRMvCq2S7JWe3KSuzkNztEdEsCTsUpyBOO+wK6irn6j0cYz9vmec6kuQnHbvqTv+CItTp725dwdUT4NF/p3qdZo6GYrck5OSN4he+TSYw6BI0QtYtZN2p5vR8moELWkRsW9vsr8cqjEw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TZCQoku8fM4fjAWLejSqTu1zWkK1BJpxvYePN0orpbiu8KyawS3Ipow51CZcZdPS3DofVk+QiX6CLU2qKoqmlsF21Cau9jl9hp/fmOiDu6zPDP7SYuJ0RGD9GiTkseARJwODaa5/HRmjBjBoHOYNkGuMbhBZL3UYh+uDNymHLwKecSi4a/TEEpa2I/KnwEOvvQy58gJonIVxTvsBkQ882iZNhCaTtuSgDpFn5/EVUo1I8vFZf9jSzXxb/iHBTt09SKr3FsYDiq/NKpYNUMeAt7+pR3eTlSHOowoz+9btSK037J34o7R88eCqdAi2QXgd08W/tiyHrtfxpsCQuH10DMbXFZeZi2ga2rVAo/Eu1Vd9ww1oVlmdFLDHyvpM0FjYPOQgeMkj9Nz3Tvp9OtcnTyM1iPVtyEQdpqxqfCT38gepGpq9sLeeFLTHbd+Nv9DX
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:41:28.7256
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 48922735-cffb-489f-6f63-08df4f19ed9b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000040.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9315

Introduce get_u64() to support variable-sized TLV integers.  If the driver
expects that a particular tag might be a 64-bit value, it should use this
method read it.

TLVs can store unsigned integers in either 32-bit or 64-bit little-endian
format.  The script that generates TLV files is written in Python, and
Python integers are arbitrarily sized.  For any given integer, the script
will store it as a 32-bit integer if its value is less than 0x100000000,
without any regard to its purpose.  This means that the driver may not
know until runtime whether a given TLV integer is encoded as four bytes
or eight.

Signed-off-by: Timur Tabi <ttabi@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware/tlv.rs | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/nova-core/firmware/tlv.rs b/drivers/gpu/nova-core/firmware/tlv.rs
index 7f278903dc8b..6a9b318454c4 100644
--- a/drivers/gpu/nova-core/firmware/tlv.rs
+++ b/drivers/gpu/nova-core/firmware/tlv.rs
@@ -257,6 +257,20 @@ pub(crate) fn load_file(
             .ok_or(EINVAL)
     }
 
+    /// Return a u64, from either a 32-bit or 64-bit little-endian tag.
+    #[expect(unused)]
+    pub(crate) fn get_u64(&self, tag: &[u8; 4]) -> Result<u64> {
+        let value = self.find(tag)?.value;
+
+        if let Ok(bytes) = <[u8; 4]>::try_from(value) {
+            Ok(u64::from(u32::from_le_bytes(bytes)))
+        } else if let Ok(bytes) = <[u8; 8]>::try_from(value) {
+            Ok(u64::from_le_bytes(bytes))
+        } else {
+            Err(EINVAL)
+        }
+    }
+
     /// Return a string value.
     pub(crate) fn get_string(&self, tag: &[u8; 4]) -> Result<&'a str> {
         let tlv = self.find(tag)?;
-- 
2.56.1

