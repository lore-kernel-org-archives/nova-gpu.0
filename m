Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552637;
	b=0utcRmETZzKHSLus2h/Hq/nIxE0qf9UYNEb7/8h7qkfX7BztTvDPuG9lNLanrgk7xjuy
	 DeSscCPBZXVDuQNJbryhalj3V3HuWevXd3N0qa7savmXyA9fjIJRibYaRAytxYFwvUDfd
	 1kfcG/l7fq0yYp6gl378q/ZQIEwPkfN+FkQZEzqxUNWixavHKn2lLhp5efnX5ddmWiA6z
	 qLub7ADX698p7a23MI36noQQOMHKkUdHcBPm3sKHLfXPTdhPvZZXzgX3CIoDrcSQIyfxJ
	 fWLcnAYnJvp5JE/W27y2FvrJn3S+GDU3IJSb+bJDrfMHBC6QTPgfUamChpJjNHaQr5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552637;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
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
	bh=b8uYYC0OTzBgHemhBIBE9IWBvFFHYoewH+un96JOkjk=;
	b=F5waA+M0RxrKEXMgXUKY3RSa0CepTxzI6KiBO8+TU5hKOP9FennoDgfdA6HerDtGbaoq
	 3D6Y4yg7+UxPFqb1rTOtgnzqSLcaqsDP7rrNuQWj061ZDbbQDaf9BdXyxgokItlOr5fEv
	 WW2WTbEbjXVdni14eLao36IAAUGdnYMGlcLx1qj5K3GI4ouH9uRVAPOTRC4ThP/sC/8KC
	 3PiLirsvszSbqNeW3tno3XhamvyxasHVOzAr3vOfCx3645fhqVc3E3czhtPpvieo4nK+I
	 pAb3vyepeiM8CKx5D2XSbf3xdTbZpdzD5vgiKb6TDkfS8acyYf4zKyTo4ZmZ/CXOMHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TCSxJGxa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013029.outbound.protection.outlook.com [40.93.196.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8FF606A68A
	for <nova-gpu@lists.linux.dev>; Tue, 29 Dec 2026 13:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8FF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TCSxJGxa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JmRusLiD8ZoiDEi8FsXHwWhuszKSSkUnx5Qp28o2aAa/pPQv3QkHA6c+PQQ6FQlvRMbUn2Evg0+OGynYA0lpyh2uI+qJSurTKDl5pguABn4CboJWZmjnQOiSduFTSGrBPV4of2MQHCCxFuFNr9hMF7D+BygZFNTAQ1WZc3tFp3e86J3uE9TndIk1+9+QEWLCDB6kule3umHQkh65u4NKLaCpeDDkVIOgQxTAtKR2ERX56xf4UmupvlA2CKIFOtIF8QBWfyedffH07RxgCsfX1lBT3C6MDvp4kXA8OC0rqIJVSBiIONa1kCPT2+RKR2lTV8kEXTQsOZlTs3apQ1sJBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b8uYYC0OTzBgHemhBIBE9IWBvFFHYoewH+un96JOkjk=;
 b=fUx1bNijZnc4A+fQHvSK7JBvNld5XwKP27QWJrevN/LgODgk70hmKdnuNd9GhO+mjX8BMgSeGnYMZTeidmHmtWtJ5tx+6UywQTDpXmqKfCsQ/ivhkafo0O+2PWz5Trs4BsDna1oQOWY37hccDGZz2Ngkt5115sf7M+uuYCAI3H9EDwq/Jn4pEC0zx9n7GeZOcHGDApPGVIc0Mt1G5osyqLzBUoQl8GxSisAEIqQKJO8vhlPkIoAKPv8bX7toT0utEF8dI2wk0XTSSfc6JdZEqwWS4AZI7HaFY5NEzxglneTzJR57e0Dcn3p9WS0OGxz+8VeVAnyhxs8/TgPZqzqXeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b8uYYC0OTzBgHemhBIBE9IWBvFFHYoewH+un96JOkjk=;
 b=TCSxJGxaiXcNsB1lxtZIM4M+5mXu4hLYR7lE5Jf7yP+Ovy3+rH1XEaruRWFeTgSSticb/UV/kbyR35ePMOQAj9K/jQN4PEm5+mce2isjIZ0XOfpoaxjY6KjzFkdUVu2JPUR8PdLyWYYXkHCRnnxd38Q9wJsGLzjN3szHfsE8CLyzYRhbbzlk0du2OtjDLYWu87qzXfuNbNIlW6RzzEM0/0ixv2+lvX5jmIo4nbZU+hs5peeA8PrSDqtkh5V3IvgHSPYirvDuhXqOeHXEj0bIZt7Ieleeb6LbVfPhoJ5vnW9mpZ6wnv9lHhhNa4rSMCUKvdy47ODxbXvk23OlFXghBw==
Received: from BN0PR04CA0115.namprd04.prod.outlook.com (2603:10b6:408:ec::30)
 by DS7PR12MB8372.namprd12.prod.outlook.com (2603:10b6:8:eb::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Tue, 29 Dec 2026 13:57:04 +0000
Received: from BN5PEPF0004698C.namprd02.prod.outlook.com
 (2603:10b6:408:ec:cafe::67) by BN0PR04CA0115.outlook.office365.com
 (2603:10b6:408:ec::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 13:57:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698C.mail.protection.outlook.com (10.167.245.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:57:04 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:56:45 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:56:29 -0800
From: Alok Kumar <alkumar@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
	<linux-pci@vger.kernel.org>
CC: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
	<skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
	<boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
	<lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
	<tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
	<apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
	<cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
	<alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
	<kwankhede@nvidia.com>, <targupta@nvidia.com>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
	<boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
	<work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
	<kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
	<peter@colberg.org>, <xinmengs@nvidia.com>
Subject: [PATCH v9 07/29] gpu: nova-core: mm: add VramRegion
Date: Tue, 29 Dec 2026 19:24:00 +0530
Message-ID: <5ed100f3eb702cb7b809b8598c9eed69aa8bff68.1798550026.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798550026.git.alkumar@nvidia.com>
References: <cover.1798550026.git.alkumar@nvidia.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698C:EE_|DS7PR12MB8372:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c9b361f-e19e-4806-0c1b-08df65b39e76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|261223233116899003|22082099003|18002099003|10067099003|261021135927099003|261021121427099003|261009223027099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	Asb9dmvQpXdiI7r6yDhktIQf6vx9LEXuVtuTWlkeADuVcO4uh/XBo642EZLISnImld2IRWp1pf/ZbKprPXuCL76Va5zIA/EkWSVxLNDGwR9wj96L6kjWbY6hB4Pv27MSCAoNZJTZaqIMLt2WOWXYaL1dVlaznaX56SkW+/JGSrtEjID8fLvSweHCNxPJ6zo8MXr/yErPvIv9aRQas45+30yLA5oqptQqcim3ov6uUGtU6FL20b/Qz+0MbEmUQ9mfL1/eP4yQJNMPtDUHt8OJnPDfJVDJf5/LM9WnNG4fYN/snQ02U84ihu0dpE6RhqXyZ10plvc7iageuv7D7XlKD9i9GFbsoNEkDryiOeXEMwMmDbFckOOL8zyZ0ilKMmMgH4ct3BWYB/D4EWkyj3wX+FerK7fPYF/m4ncFPdMGrZQVnAwz94+PKGevQfjndlwzvEpNnMhDq0iY4ptT9dGrEM7D+Os/JAlKSetEC60z7j2ma3USLnN0iAKkY+bL/P2xfC01xQVtj2aGka/42P3cazrqMubeT+8eoJefM0074qNzQExwpV1awtisG59ESK9r8K1a+LrmFqmvD/U3JpgYqJRCnrQFoEueSOycY1xKXIRaIcUEvUc+pG9xldQkPoYE5SQlvP02QPT5kgRyTNcLobfaaL9CxXZSmDN2gAeqm1CaCMgk5Eyrf3yRywkXrL9h2iiMfhZ+nd3V4UE0tEmKFA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021121427099003)(261009223027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	t4UBRBfxno5jvUgHpxtQZuKWArBb6sKGlAullZ1B9P5zzK0armU/P9kjzyE3pM15P+SowBobjx1hvLe6NOmgfrV824YsmQ8gSZmWHj1xyyaMxJreQqfZIZDdZef61syt8OwT5HH/WAG6BmpCBiJn2kZ+lb0wDmJVebWp9yJy+5gsNKLCRqp3DSuxVgE1pmctxZzaQq3HRVwndF4Yki2NDpjoTPlMMcNX756TL1CTWI1FY9gnuafyloxY8z2qDBjry8ZLPQdtEa2vkzsXtGd3U31s9zB8tZc/mrRW/KFHwV85kpxDYOYUko5mhJI1f5R8M3WwAbqknN2v5iqePbL87+KGgQ/1kRfl/s5XueI0t24bNcTVBdSK+DxtexuX3UXa72FMsFGiudf4MvfZNKY9WbqwdLXwOJJGyNhkLcOYZ4YJKQ4Hf/zhB7Fxjc+CddEz
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:57:04.0591
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c9b361f-e19e-4806-0c1b-08df65b39e76
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF0004698C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8372

From: Zhi Wang <zhiw@nvidia.com>

BAR mappings do not necessarily cover an entire VRAM block. A region
view lets a mapping select a byte range within an existing allocation.

For vGPU, communication buffers occupy only part of the management heap
and need a BAR mapping of that range.

Add VramRegion as a bounds-checked view that borrows its backing
VramBlock. Carry the backing borrow through subregions so Rust prevents
these views from outliving the allocation. Creating or cloning a view
does not acquire shared ownership of the reservation.

The owner remains responsible for ending device accesses before dropping
the backing allocation.

Cc: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/vram.rs | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/drivers/gpu/nova-core/mm/vram.rs b/drivers/gpu/nova-core/mm/vram.rs
index 948ef0c2cfcd..7148ecef40dc 100644
--- a/drivers/gpu/nova-core/mm/vram.rs
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -21,6 +21,21 @@
 
 use super::PAGE_SIZE;
 
+/// Rebases the nonempty range `rel`, relative to the start of `base`, onto `base`.
+///
+/// Returns `EINVAL` if `rel` is empty or does not fit within `base`.
+fn rebase(base: &Range<u64>, rel: Range<u64>) -> Result<Range<u64>> {
+    let start = base.start.checked_add(rel.start).ok_or(EINVAL)?;
+    let end = base.start.checked_add(rel.end).ok_or(EINVAL)?;
+
+    // Check that the rebased range on not empty and fits within `base`.
+    if start >= end || end > base.end {
+        return Err(EINVAL);
+    }
+
+    Ok(start..end)
+}
+
 /// A physically contiguous VRAM allocation.
 ///
 /// # Invariants
@@ -81,4 +96,45 @@ pub(crate) fn new(
     pub(crate) const fn range(&self) -> &Range<u64> {
         &self.range
     }
+
+    /// Creates a byte range relative to this allocation, borrowing its backing storage.
+    pub(crate) fn region(&self, range: Range<u64>) -> Result<VramRegion<'_>> {
+        Ok(VramRegion {
+            backing: self,
+            // INVARIANT: `rebase` returns a nonempty range.
+            range: rebase(&self.range, range)?,
+        })
+    }
+}
+
+/// A byte range borrowing its backing VRAM allocation.
+///
+/// # Invariants
+///
+/// `range.start < range.end`, and `range` lies within the range of `backing`.
+#[derive(Clone)]
+pub(crate) struct VramRegion<'a> {
+    backing: &'a VramBlock,
+    range: Range<u64>,
+}
+
+impl VramRegion<'_> {
+    /// Returns the range covered by this region.
+    pub(crate) const fn range(&self) -> &Range<u64> {
+        &self.range
+    }
+
+    /// Returns the length of this region in bytes.
+    pub(crate) const fn len(&self) -> u64 {
+        self.range.end - self.range.start
+    }
+
+    /// Creates a nonempty subregion relative to this view's start.
+    pub(crate) fn subregion(&self, range: Range<u64>) -> Result<Self> {
+        Ok(Self {
+            backing: self.backing,
+            // INVARIANT: `rebase` returns a nonempty range.
+            range: rebase(&self.range, range)?,
+        })
+    }
 }
