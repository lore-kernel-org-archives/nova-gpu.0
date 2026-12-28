Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798456157;
	b=U+RUrxBFj+BdfIboFrDrUdQCjrOqo42gn3y3cHqnGC1hmVq7SjuGBYSIi1IVagiQleox
	 JgRjMOKfa6wOLw+3NHREipfd6jcXPN1gGBELRY5KUM/i+woi25tGsOzV5K3+aPARgVamw
	 QwI4rqXcK4zVJEz3D/4T4wSTo34UocDqQoFvLS2YXngPvomMK6iwhEFrrilqtAUHLxX3G
	 qQyFu9+U+lQwrpHUxenhuhc5fYXTGH7Q7tG45OcVH8OCv1J5JWlCSIPIUIe+icPPHtiLd
	 zIE71PsbttGJxtIVKo7CimmAxxdp0+QEok7CamGX+MGBzLq7JF+lTE53UvFb9VXqY2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456157;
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
	bh=rlQHt6laqBajmnOAvCr1Ki6WuN8u4rKMimfwq0d3tHE=;
	b=UAZTTwESTXIYlo4ygaMGfUKaD6OfU8+BTFYcxzZXMrPP68BFOAJuO3UEvXzZp6hXP5ID
	 /qYJGsuy8KP2Y5uhA8lpIXUsT6idMuHg0RYnq/Wca/n+w9UWMj9gFObty1kHgle1SrOi/
	 Db1C+rVNzqN98hnA489AAzijifiYKp+Z5QRb1J6oEgpcJ9tLNyjPqbcJu2AxhmpjEN/ze
	 evNwiVHU8Sv9peeY1jKRl4bmU3mBC/K4ZV5so86GZScqE9gkiODDzZgJJW0eSFZHadHhi
	 2pwULyxQbZx9onmwtgMwdjjF/L0a3rvJQ7lC93JPpoWRSVGM/hWHaG7aO7+R/E+8jTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WmWEPa4p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.40
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012040.outbound.protection.outlook.com [40.93.195.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDDB606A68D
	for <nova-gpu@lists.linux.dev>; Mon, 28 Dec 2026 11:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDDB606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WmWEPa4p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MQX2BoJF73LpdokoNcKcBBR5oWZioXhqoiWKjvAZnOslF1vcSaHbcSOFdweQU+IPK/Bt0cGlRO3+blTVQtqkX7GfGffcijXCwZ6bxVn8lTW0nu80j+amifN69JrObkGICviqvA884SiHBNbnCjP2/h3GSD83U5CD2Vx0ThJQzVRFftsEL0/savg7xlP/azA19FlJwP9EFmcDv1iI8cMRPAu6fb+4SLOu8GQcmPHepzPm9/aR7pbiVllWernQbzSAF/ZNM7CuTZ5CvvoQiftkgQLr8TRrKZSld6cO5e1/j07NMPA71qVT+LW20DgmcHuUGG3WirygJMN3zDlR7/+EDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rlQHt6laqBajmnOAvCr1Ki6WuN8u4rKMimfwq0d3tHE=;
 b=bakN+jGOzHI9j1YvAF3AwUP4VY+ZynDUAKEN1Li8MXyRn6LniUK3UOICGnPpZNtLs/Nf208bR+lr62Pzj03gwItBVrP+6lArBbzWCRovoqKs4t5XuBGm5YMTf8FB2p56no6NEPaUUogqFoAD3pkzR4ZSHPOgOJwa3jQTMZ3zLcZbfaM3I6snyAD5h60Il/7uBF4M2TAehr1iisyVvxvEQxLuSid5XRGv0XW9oRAaQw6Tc/uN9xng9kmUwDhthhEG66zklsmEofovp1nwlcZiYmUywgPSh5PdhlIUFdnIXrgwfzEuByXzqVA+kL+7AUkFNXrXPR4xJQKSAR6ABFHaHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rlQHt6laqBajmnOAvCr1Ki6WuN8u4rKMimfwq0d3tHE=;
 b=WmWEPa4pIUjuJA+6vGWz8AQl2bIC+f15A+JSBN+jjaqLCcboa0LYJE3xXdVY2L60Ir6mMCS+6pPrsMRhb0z0UOSATyWykoNybMmpRp0p8UkhnYFY1dnRc2cdwPdWR4WxMrtz+5iXUgS9rq7KKEHZH9cZgOiuar8loatT/IrE92ccY3Priqvid51GjcUHnw4dmd1qfOrBiQ1CQ00AoYHpryRqtL8caKmuggiGfTVyFCHIkuyJF53oP7QA/m7gEPpyBgsI9MjOxrhCfqtZvid3ooQF02byFZPEd4tJWz1Y5ZAiVE7yKLlyYnqQGh0Mn5Y0utvqvgUMfxLigm/QFonH7g==
Received: from BN0PR04CA0148.namprd04.prod.outlook.com (2603:10b6:408:ed::33)
 by MN0PR12MB5715.namprd12.prod.outlook.com (2603:10b6:208:372::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Mon, 28 Dec
 2026 11:09:11 +0000
Received: from LV8PEPF0000005C.namprd02.prod.outlook.com
 (2603:10b6:408:ed:cafe::a1) by BN0PR04CA0148.outlook.office365.com
 (2603:10b6:408:ed::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 11:09:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000005C.mail.protection.outlook.com (10.167.245.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 11:09:11 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:08:55 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:08:51 -0800
Received: from inno-dell.home (10.127.8.9) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 03:08:45 -0800
From: Zhi Wang <zhiw@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>
CC: <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <apopple@nvidia.com>, <nova-gpu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, Zhi Wang
	<zhiw@nvidia.com>
Subject: [PATCH 3/4] gpu: nova-core: fwsec: check command descriptor sizes at build time
Date: Mon, 28 Dec 2026 13:08:17 +0200
Message-ID: <20261228110818.3098203-4-zhiw@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005C:EE_|MN0PR12MB5715:EE_
X-MS-Office365-Filtering-Correlation-Id: 00d710a5-a3c5-4848-19a7-08df64d3003a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|376014|1800799024|7416014|23010399003|36860700016|11063799006|56012099006|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0OxWOpGJp3EIFOruRY3dnvTY2nMaEAfPo+G50IyfRSupev+s3RLqvpodQXZOeWLomQdXR+fVHdhNs2j443ao9KF/Tlr+IE45MGUCbyeyQctluWcfiAILyVXGEFy1HXRIKY9elEsUexyJT2iHoXoiLYC6h1H6FVNvMO6Mjf1rqe9oHz4A59lYe+GkTGu31b6+qYbGRYCrY6VLM7BhCaL2MHSLszgH3ENKq/H+qbxXVss/97jk7NSiQ3/KBBNZdN6BD5uyqkR7MQFecTiPy8Uq703sMWwCAFUFKhip+IhTrIgLPF50AMdh+X1dOwW+1WL/Svv+fSjebcfYhIVRcCxYpYFDVj8G7Iy5nRv7K7prXYgRDGzQBpPU11hRa3+IMkdhnLgpG/qJxf5Ju9lYd8fDuy3vQTzsQhq6xSYAhOa9DtvjUWuj97x1E9JzSwStSnuNWsXWfId+/77a29z/C/Exqgl3PUkr15l0tBhTetaV/lM0lcf+D16ZWsxogsNdOPK3lpPIfm+ewblPBiudcHN+ifGIYeOEE5+4jTxUijBcXQxPh3TYP9H8Uin+QeurZ9zF9PkukaWX0a0oNZbfod5VfGR6uezHFCtn/z6OS4G8I6TDhyvNZslVwAvF6tSDItd0ZKjsGKtba6nk8xDRjCvrI8nQhZqqY03pE5eghLuqaBkz1fZgiyidCRzkk1Rn1fqxPMy9IbXxAekxUPbxQatVYA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(376014)(1800799024)(7416014)(23010399003)(36860700016)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aNAmTOygzkvc5FFQ+LIhJ4u3XWqODEHf2mOPlXQkBmNRw3YabW7Tie7hT4bQBu/tSiWEYprzUqk5lLErLyr+aFJ91V+ldo/XW0LY65i/ASUtmSUcm1UMh+8efkgSenw/k/cyKzvLuASwBKhpIPd3UyDL/pxMRAa+Nln0J80liqTlb41YIxavrITwCxWjGeexEl1Jj/3c2mY4bLRkFzRtVPRRlMFhS1dUi0BFmdTHz87+8mTXG3VWUDwkewER0hJzRbsB4SBMzW9n6rNE4y92vFkf+GtcxeA0vyZZQwh769Y8HKobuPE7DePLgw4G4hEy09pvDUQQAwQNOMcVGUySVGNhGG1JIrHhyRO6n/MU1HavRVXUCYzokfmsEYEi540DuCqkFU9st9gzhg5dPOO6B5bEhUyZNTwPqntQdd9kn5/Ru7emcqvRrgKNZI2jnYKU
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:09:11.2756
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00d710a5-a3c5-4848-19a7-08df64d3003a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5715

Now cv!() has been introduced for checking the known size at compile time.
Replace u32:try_from() with cv!() to make an oversized descriptor a build
error.

No functional change is intended.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
---
 drivers/gpu/nova-core/firmware/fwsec.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
index 3f5a1e5fd9cd..059fdb37d5c3 100644
--- a/drivers/gpu/nova-core/firmware/fwsec.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec.rs
@@ -276,7 +276,7 @@ fn new_fwsec(data: &[u8], desc: &FalconUCodeDesc, cmd: FwsecCommand) -> Result<S
 
             frts_cmd.read_vbios = ReadVbios {
                 ver: 1,
-                hdr: u32::try_from(size_of::<ReadVbios>())?,
+                hdr: cv!(size_of::<ReadVbios>()),
                 addr: 0,
                 size: 0,
                 flags: 2,
@@ -288,7 +288,7 @@ fn new_fwsec(data: &[u8], desc: &FalconUCodeDesc, cmd: FwsecCommand) -> Result<S
             {
                 frts_cmd.frts_region = FrtsRegion {
                     ver: 1,
-                    hdr: u32::try_from(size_of::<FrtsRegion>())?,
+                    hdr: cv!(size_of::<FrtsRegion>()),
                     addr: u32::try_from(frts_addr >> 12)?,
                     size: u32::try_from(frts_size >> 12)?,
                     ftype: NVFW_FRTS_CMD_REGION_TYPE_FB,
-- 
2.56.1

