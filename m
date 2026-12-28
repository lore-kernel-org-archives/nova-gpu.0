Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798456141;
	b=tLI2GumrBJguEOI19RxbZ7ptrQJF/hn95sjFmI7N7YXYBTMSJswFigW1Kg69/4Tg250u
	 Cv4/QIT48hFRx1df65gbIg3WwMO3P4EjEgC9Fg6G2enQ16+vzYfDHfKNSZG/eV9kSHpSx
	 RVa2kuJVY0bwnveQJnSaDUkQKY0KZ7yXKOsSgzwJgjvj9Gi2sslFc1kH8deAzLYtoaFR0
	 SRonI3p5gKDvmNMYCaPRzisut9pl+PPMIkT+vI+xtPX5sLr7yjiz3NkgP28zPTawmb7FI
	 VX/b3LKakdTABXz7G1TNBdVH2UkMA4+yDu3FRvyXIoC7K6VeLfGE80Mp1xFtt5QaYZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456141;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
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
	bh=LUXKoWP0kS79XLC2dmheM2ntIMpoBzlv8JZr+cCsFXM=;
	b=EiYMdbfMXbAPOgmaWMf8k2YlwbSNfh23HAXjHx7i58d8ioKKalp7f7o9siISUC4StjwF
	 3xPPoQyunQUR65wJGPeFKWFpeIqO+Uufx8/iCpJBG6aVgBM+qyciHOj/lnRw/c5pHoKay
	 aoF+WFEHlYK2N+LO+rG7+VyBEbGPbxphpTGp/cdELW3ojjKU8qXR+XSyFiUCPl03yDFqs
	 qZUWLyk2wcgEcP1W+VVuOg4HdDhuguIc5l0xbMHHh9WPBrJthcrW1QNp2XcHpMcRBVgr5
	 PtE4vd0wU97YKqZjp9f0ekHLVsDyV2ZvZXGUYUNmTLJTxxL3mzudZv3OzsFC4U22T8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NlmtsZhj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.56
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010056.outbound.protection.outlook.com [52.101.56.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF12606A683
	for <nova-gpu@lists.linux.dev>; Mon, 28 Dec 2026 11:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF12606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NlmtsZhj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HEzfiZMuQw6Bp/nrERH1T/fq77JBZnZlJOZU3QAwqvE+QpaiEYTq4bvtK0FrGpw5WbrtkdR1EmUXHhtE7niBp5DDRnSu+/eYsN5aUImh7W6HBMbYlFnl3SDyuGnQlNHaA3CnU/nw/Sij944hX9YODXNPakakO2EU4lShPKZsEc+iue0ghTzQTQzb9h8yTXR4U6o+af0DwUVSbKH1yEOSI2VqmvGh5saYt0qGpVBizQWFEguaprEoy+4nYuF54ICdKBwpYZPdOYbt/1cKYIMR1/Ri5pXEHM/Z75K5o7Rr6Vk50e5pAD0+peqG3NzwZmFls8tjI/CtPsViGAiHziHp2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LUXKoWP0kS79XLC2dmheM2ntIMpoBzlv8JZr+cCsFXM=;
 b=qRjWe0Fq7CnNWII/dYiBN8u//jl94rVxdf0OULlqpv+gRDV9znpdiV9951V8zS8LzVMocvytKeQVBoX89qJBgXMLLzSG4AL5ir0Qe0ijNJWpge3z28Ek5Ak04c2fy8HF6Q4HunoL+7EIhD3CjJa4y2EKLN44QlS0L5MDPvKdcrwCafP/LpDjqihE1baDQ5utSFT+TZdhhu2hWNUhHegiDH1uoatliVlXcMdYKJKCzcNsj+xpM/i+4960c30G+YU/qx6JiolhTG7m8o8HZg8eHfROn7lBn6BpZpaz4p6hXboRgoJiQPeAcNoGMepOxajep9GyJZOc/+jmjRyX9vqV/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LUXKoWP0kS79XLC2dmheM2ntIMpoBzlv8JZr+cCsFXM=;
 b=NlmtsZhjCaAxgw9EEANZj0NtnTZjUF1pBykDrUnDI4kLEWbEB0L1V94hsJ2TePTHda8aRepEhVLYS1GUKqrf7JnrLhbdYA7kKVyp2sQTKVIxgk7qxjAOvUTr6vjd7i37Pj4WuGnNvgkcI50QuQjWdKXJ3VH5zoCjlsAHA21xu82IvRrf3+xPMPbYnQAHK7jCeOp1rBtHfwfufpzkt+9aRf9v7vAikOZnkcP2Zlt7vUzkToCfq51VlDi1qxdZDcGUIXaoQlQ6bxT9wtX6IyK5amP82QG0c3mjHukByYhJbHLJCmj8ByvvbKXdVnMXPxWiJykQhQcMAo0TIAtsjlm57g==
Received: from BN9P221CA0022.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:10a::14)
 by SA1PR12MB6848.namprd12.prod.outlook.com (2603:10b6:806:25f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 28 Dec
 2026 11:08:55 +0000
Received: from BN7PEPF0000009F.namprd04.prod.outlook.com
 (2603:10b6:408:10a:cafe::58) by BN9P221CA0022.outlook.office365.com
 (2603:10b6:408:10a::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 11:08:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN7PEPF0000009F.mail.protection.outlook.com (10.167.248.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 11:08:54 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:08:40 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:08:34 -0800
Received: from inno-dell.home (10.127.8.9) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 03:08:27 -0800
From: Zhi Wang <zhiw@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>
CC: <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, Zhi Wang
	<zhiw@nvidia.com>
Subject: [PATCH 1/4] gpu: nova-core: fwsec: rename ucode_dma to ucode
Date: Mon, 28 Dec 2026 13:08:15 +0200
Message-ID: <20261228110818.3098203-2-zhiw@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228110818.3098203-1-zhiw@nvidia.com>
References: <20261228110818.3098203-1-zhiw@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009F:EE_|SA1PR12MB6848:EE_
X-MS-Office365-Filtering-Correlation-Id: c9f0bc2a-dfa3-4100-4027-08df64d2f65b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|1800799024|82310400026|376014|261223233116899003|23010399003|22082099003|18002099003|261022115727099003|10067099003|261021121427099003|261009223027099003|261021123027099003|261022075727099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	R3zJVs6gbumhGJfI5Skw1JvdtgOfrAjmUErCZ7G+nqmfSiau7XAJxZ7oR9mmYonemLigVE5MkP+fLRKX1YKeHj2TgO7vJTw8UY1IzfE/+0zA8p/RuRoNKk2676Rc89RHmVLIzCNMtWR4AElFAjC8F/gvvGuQQ9EzO5XfoxGloKTxgV+aw241zV+Z3DaHc8cqZlW6QnGKXg3TM/+Ni1EI4A6PlQlFi9MFCPMlIlSThrAl0e3XYw6mwPJU4ewvwA4Up6kt2XfGi7JV0Ggutu68EhAIcWt7sP1V69CTKwfipK20w7sqUxfaMsxVfbniN5oAIcRnuiRQBiIWeLLwtg1d6naY2Gp4yRYkEtlIkZR8RecoPTaGoLYvBySoSd52mQqH68THZ+oUwDKkc3Oplyo5uZAgQTWL1TmtqoER6mglwWsxt/c7vF60dVVpARnboSnzC5acRXIhQqWHXCPGwg7X+lSQNA+bip26LOwsj0ECAQaXWGz1QacE+IbaC0a/ndNI2+m/Pqk+Sa3u9gC5UiN40SGxQ4PeZZ/AqUnlewCrGgoT2ywk1tZc3O/5wr3nFoEYNfQPhaZHLNdnFqU39OAROcp4q0OrglJ/RRH1QPFAOCGTJUp66HyXLsqAzHJrrinmPSV8CoLngyubrkBNakDENBNW6R6Y3HgFeQyrgRm3MzTLWhJuM365FIapqVrT6UTcnRQX6mTIY4ANwhyERk/oOA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(1800799024)(82310400026)(376014)(261223233116899003)(23010399003)(22082099003)(18002099003)(261022115727099003)(10067099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022075727099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	g1AYwyDfe4OdbmRVkzYbOWlMq+viALUSwCdUIcbNn4PnPXv0vUio2mOFzPL7hRi8hA9aJBbbiGLn5leNniEeE+vKwEwFwXdgh53ptZySZ39X92Ci4bX6jU6+48IVM/I91DCrtTGbPW5Zyy1j42ZIxjTGCIs9I0/heiQzVf04uPzuUGjlTMWGiMG0yq5bKdWDNRCF2JKJm+marfY3TjFV/oLXHg7ODmGRKjbWNV5dMl3hLCqvTQljjUuUiVbvdKjbKCfwTTr5sB2ED//PPykVm2/s0WDChAj94MEeN3P3LKE2neLQq7Q6bLV658OOZnR9FLfHyOQSvRZXkh69xNZJ9jlpeLtYynx77W35C21YvFf/UOCjkZmzmEuCxijsre3dlV6uG5QpMXSqYDw7RUWi8grQDD+33TO7+sYXWgiftaYGlGARkJePA9P3t4AdNj33
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:08:54.7220
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9f0bc2a-dfa3-4100-4027-08df64d2f65b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF0000009F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6848

ucode_dma implies that the new_fwsec returns a DMA coherent buffer while
it is just a KVVec and will be later copied into a DMA buffer. Rename
ucode_dma to ucode to avoid the possible confusion.

No functional change is intended.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
---
 drivers/gpu/nova-core/firmware/fwsec.rs | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
index 3c541aa2e427..cf339825ec76 100644
--- a/drivers/gpu/nova-core/firmware/fwsec.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec.rs
@@ -313,7 +313,7 @@ pub(crate) fn new(
         bios: &Vbios,
         cmd: FwsecCommand,
     ) -> Result<Self> {
-        let ucode_dma = FirmwareObject::<Self, _>::new_fwsec(bios, cmd)?;
+        let ucode = FirmwareObject::<Self, _>::new_fwsec(bios, cmd)?;
 
         // Patch signature if needed.
         let desc = bios.fwsec_image().header()?;
@@ -362,9 +362,9 @@ pub(crate) fn new(
                 .sigs(&desc)
                 .and_then(|sigs| sigs.get(signature_idx).ok_or(EINVAL))?;
 
-            ucode_dma.patch_signature(signature, sig_base_img)?
+            ucode.patch_signature(signature, sig_base_img)?
         } else {
-            ucode_dma.no_patch_signature()
+            ucode.no_patch_signature()
         };
 
         Ok(FwsecFirmware {
-- 
2.56.1

