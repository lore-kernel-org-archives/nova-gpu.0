Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297932;
	b=uqy0Yk7bSeykONC1+2kHWGVQGl0Rbo93iB/54IQSlfMgE3IW8i9IGN8goc8mznS1YgjC
	 kS9q4c/Qa7Gt5MB/qVYXVsrjymsLwjo7wHgoi+8SrZfA5qCMPKE0IdQXeCKjIN3IZjJJ1
	 6JUUmQTuYs9sdMU53NmiU39iP4DJe8ucQ2OcTwoohl4twoK+HwShIGyEkso5tKZgBltNJ
	 WmcvOrAiVAw/h/zbQVe1mEvaQ1jlbuwyywzSr4CJRTi+bslCnhGfqxyepSbzSD70IoKZB
	 oW7r9koZamO4cnvW9sh9ez44s7QcSGpCpXER5IxR0pYuCZp0ozm3zZ9Y56HvhfnPpnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297932;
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
	bh=LpEXRsN5JxRCcYe6Wr1/hBqI04w5gVgPHfK3pPqgu/U=;
	b=dE4NUxF6VDdEbsrRN5kAbYARKg2vANFWVUzwn2X+4EIpqeeUiPv6spClCTPxDuGbaheQ
	 +p3YePU4nnbDYEFkVrIPz6We36y8nGigcwQrZbCww3brstcIILRFBJYYTm33ggoyX30T1
	 tQnGNoj93p/tcafNRlTCcjwV6Hh7USWUWvtKH17kilhLJGAYtL2HFzu8wtDZBc54u4rxY
	 nViC6Wk++moqZnmNhzMEt8Ukm3868+3rs3Y5GIXs1nbAGBTX/BMt3qM10jl+JaDnhAd05
	 MLlZKyLROckjJ/iO3q3owMGFM+h1+mCiFBvG8GZ2l1Y4hBQOtk5DaudW8aR92cduKjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="ezf/BINL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.33
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011033.outbound.protection.outlook.com [52.101.52.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2296A606A338
	for <nova-gpu@lists.linux.dev>; Tue, 15 Dec 2026 01:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2296A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ezf/BINL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g+t2t9zM6RykQZNVrSCDEWsEykfattdo3LLvoJAoxnJfi5hch6YtedDlvNlvBV2DWDytifK8FCdEyxd+8pWHBqfF9mcTxZCeiAwAo8mB2vC8kG+zGjgl3L3kMm3ZcQK9gshak7I5A6Ddwz41D4Iyq2rcyUSqf/KnN9UAn8XRaM88tOVY1PNVI0LII17W0NmCM6avx5kbuIe9uj0Q3D5QoXC73QFjEwHibQbaai8C/dqomjacdVRew/kaWzem1hChrZtAybVlTH4OeIQgQajzK1NaFxSayPQ89yrY77i8l/J4NCcbGFWYQ73i3RHARSHLpBrU5bvDPzY/HoSN02zfVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LpEXRsN5JxRCcYe6Wr1/hBqI04w5gVgPHfK3pPqgu/U=;
 b=LV7vxVj1aOOuOM9iREzjnn8VyIrPez/6ddzUHlRT5Z+hF2Idw3q3Z5UD8Xh3LdrUn3oGSfkFpdCWlsJ0QobmHaZpAUCBuRgDF27I6VBaxjlHxBtfaNQv+e+wALxOpaMkCEEYsL7u75KtglXV2OmYwrU8lX7Ojzu2gy/kDlm/5AMECgP8C9HomvSYyttxZsFAV58aG1IX0mqRn/iZJvp6jG3ui6Xe6Sva/Jrsaj3iiHYtZGCnAKK6YPnmHjSa/0nCL5KLhhDl09sIjoe5zHJjYFE9Ma+dmK+6bVwVMtCv+c7meV8eONYEQ9CcmaJ978krr6yf3/szrSsFHkym00gJyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LpEXRsN5JxRCcYe6Wr1/hBqI04w5gVgPHfK3pPqgu/U=;
 b=ezf/BINLpuNbrGZYAw7r9HWzA+Gbj4DwIpM7nAZWQJKDxh1v1HH1hF4YaVv00vlnrChjRjYB3ZzxKMlb/E2oxlRdt9PcRQ59pTeSXbqNj5lKtvgHxdjnFgTLmvWxIB4z2/rCKii1D7dZuyzC4oNbQ8T/cz/RBQBZsVGjNTHHhm/KwOEXojZzkZ+EZEdPoHDQ9P8C+nTDVJwDa30VxTbL8i33/BjtQWpbU0eVPkGCptSFDHGg+hVTTXJN8DDScUzj7Q2SkFJAr8QZQx+E0gwbluJ5n2TV9DEdh2Y2S/nOHRJLfNZ2j1MqX6UP+ugVqhJBkLUwjPSP9poaVnxoV1ZLGw==
Received: from CH0P223CA0029.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::11)
 by MW4PR12MB7465.namprd12.prod.outlook.com (2603:10b6:303:212::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 01:25:23 +0000
Received: from CH3PEPF00024581.namprd04.prod.outlook.com
 (2603:10b6:610:116:cafe::4b) by CH0P223CA0029.outlook.office365.com
 (2603:10b6:610:116::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:25:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH3PEPF00024581.mail.protection.outlook.com (10.167.252.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:25:22 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 17:25:02 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:25:00 -0800
From: Simon Song <xinmengs@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
	<linux-pci@vger.kernel.org>
CC: Simon Song <xinmengs@nvidia.com>, <alex@shazbot.org>, <jgg@nvidia.com>,
	<yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
	<airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
	<kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
	<aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
	<boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
	<work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
	<kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
	<peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
	<linux-mm@kvack.org>, Lorenzo Stoakes <ljs@kernel.org>
Subject: [PATCH v7 1/8] rust: uaccess: support bounded forward buffer traversal
Date: Mon, 14 Dec 2026 17:24:36 -0800
Message-ID: <20261215012447.2730289-2-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261215012447.2730289-1-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH3PEPF00024581:EE_|MW4PR12MB7465:EE_
X-MS-Office365-Filtering-Correlation-Id: 4eef78d7-d330-4108-6e24-08df5a4a4a48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|7416014|36860700016|1800799024|23010399003|11063799006|56012099006|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nW0arJYkclXg1it6fl/hiSBIOiJ3rIzL8pvUn/BSZ5zTM0InquYDzDrIuapuwsEXjQDXdTm3ggnfkxCG5GOoXzrRWqe/rspOtyU5Jg3jcxxMB6De4y7EcM14C3KfJxdcvTO3Ka4DNxgrgqN5ngEhhZUqNFMI9I7jBm7BB8iPgalMl0e7RhCALzCaJo8F7Rgq6++fPntMLC0rw29UdjFsJOF6l53w+8cLahrKSRzVy/M/aUH2tHSUKCmfcNjboryZOPAGBV9kQa6fLdDjLTnmWvHKKp8bgzLjZHlTJqao4eIt9EixmilF9S6/P93S7Dbld38xWLG8fdPZlLwyq+SBmqiF/FxN8nEO6iXZkKpMJSE8V3RSeMAtxDQGEs/SGJSkqMp6ZDxqZHElBAamdUGMsuWj1M7wt34YZN9f3ZuH0rQOcv0/E09a25+bA3m+1n9mrOw31syFFcvagYPCQ8vpDgUnmQrGzQKwXcuPN4U6LHdXCWKXZ1NCr9E9L6HGkDKF2X8R24rMqZV/86EZ8+XmsoVUDJ23PVqrN9+az3MoD5p7u8joehrkWUVDl3rPAZ4646SuRP8TI2HDulMIoIg9ButNlUsq/n/J6PzfxOhaboqu21VpR8/hrAQj4eEvv73KRbLr5ezXGV6VpIX3uHnkmYOFYVx+4IHXEP5tM1ObGfD6NHvPPBdGBcC0A8Qu+WOsgGQ1WZUvzj9kleNED1sS7w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NAJvJeH6CQx3eGJNsOrdv6EJbzpIP4bxpXDo0PgRDgqZpdN60hATHqCeI0i78fPd+dCW3GuCQG83cW8RUAzkqavdgDbKbgMKUZWKSNarVrrTBGFbOM6Lr0iua9aCtzQyWYrQP6MRtZJ9RaXiboJhHb2vOnnyfJwkmBSWDQGo8fccargLIG/2iha5yIFoZJugp+896z++7l5714QNxT+PbHpKEJI+SrDBJjFSclYku0ZLlxIXxipTJBaCWDQBFO/2awyZitjHQ27DvbP91htqHVzTJptwotMN2zmvZiYDj2SWwwNwteria1wbIKRSneGBU/MERSLNpGxCNDlUS3UnXgJjYOuq/+AyNsbSK4Zfo+UCwQTXIX4f73TQk1KdwLQh64/IobGjCMd/oItNh3RHPrCJBsQdkn15V4aXkq5J6Y1g0I4wGCfzL8fVknaTJ/1R
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:25:22.9125
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4eef78d7-d330-4108-6e24-08df5a4a4a48
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF00024581.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7465

VFIO PCI drivers need to bound user-buffer transfers delegated to C
and traverse device-specific fields without fetching preceding bytes.
UserSlice should cover that use without a separate VFIO buffer type.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
Acked-by: Miguel Ojeda <ojeda@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/uaccess.rs | 42 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index ab6b34a0fc97c..9c7930950ea4b 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -15,7 +15,13 @@
     ptr::KnownSize,
     transmute::{AsBytes, FromBytes},
 };
-use core::mem::{size_of, MaybeUninit};
+use core::{
+    cmp,
+    mem::{
+        size_of,
+        MaybeUninit, //
+    }, //
+};
 
 /// A pointer into userspace.
 ///
@@ -226,6 +232,18 @@ pub struct UserSliceReader {
 }
 
 impl UserSliceReader {
+    /// Returns the current userspace pointer.
+    #[inline]
+    pub fn as_ptr(&self) -> UserPtr {
+        self.ptr
+    }
+
+    /// Limits the remaining buffer to at most `length` bytes, keeping its current address.
+    #[inline]
+    pub fn truncate(&mut self, length: usize) {
+        self.length = cmp::min(self.length, length);
+    }
+
     /// Skip the provided number of bytes.
     ///
     /// Returns an error if skipping more than the length of the buffer.
@@ -458,6 +476,28 @@ pub struct UserSliceWriter {
 }
 
 impl UserSliceWriter {
+    /// Returns the current userspace pointer.
+    #[inline]
+    pub fn as_ptr(&self) -> UserPtr {
+        self.ptr
+    }
+
+    /// Limits the remaining buffer to at most `length` bytes, keeping its current address.
+    #[inline]
+    pub fn truncate(&mut self, length: usize) {
+        self.length = cmp::min(self.length, length);
+    }
+
+    /// Skips the provided number of bytes without writing to them.
+    ///
+    /// Returns an error if skipping more than the length of the buffer.
+    #[inline]
+    pub fn skip(&mut self, num_skip: usize) -> Result {
+        self.length = self.length.checked_sub(num_skip).ok_or(EFAULT)?;
+        self.ptr = self.ptr.wrapping_byte_add(num_skip);
+        Ok(())
+    }
+
     /// Returns the amount of space remaining in this buffer.
     ///
     /// Note that even writing less than this number of bytes may fail.
-- 
2.43.7

