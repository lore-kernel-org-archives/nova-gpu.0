Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356122;
	b=X9/AbDSQBYm/hqNR/up9ilOvLeQcRzt1aO2Ob8coFrxts7f8UVNRRBHn+EFNvyrJ3JD/
	 v0c86MuuqMhapUWWhpev18FX6uDmR5TSzhpX78kOBkM7zaOxXFkWGUcM71Ylvno1/8G/r
	 8V9qJPE0NywBfecYeT7XrtjRSbEtpfxH6OQkcPFMXOmmMbrRjLt6eK13bRmtn99PnRW50
	 rOCGE8tUImJcZspEwYiEgnv3RO4acHdobnX7cR5czfaESJ5RtS0Ey3rGxtT/IHCejv/1e
	 jecRNTte5Lpt8ARZQsbqrPbbh45FInPmxDW9giLwVDt/C81sfN55DQmVBEvSsFXzmyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DIimMg0D4x49oVslfs0fxTX6L2UwEJWWVYdGF90ZKRE=;
	b=2LX6FKN3b2qT9Jje89O5ikMNbRWoIHfvCLh7hr6Y66mIx9jbarlfTxEAVY3Kh4MODYAG
	 iN6kODTsjORhMEY3K1uXXv+YCSt+J/vLpiCvaoJHHK3NaqXDzV9FZNv8tOSrhqzXRx1xj
	 ZaCwSSd/lCfTsIevX0cQVXE6JXiv/cQHj666lo4lO16VSPUogMTje+vJCFLt7qZZso4Nq
	 gkWHpChBbMtAeAzxn5L7jrfhEhaHXTQUAFEucBNmfrhQ+u7RRskmayQI51zqPPBARn8AX
	 C6I9gmYJ66IQ4Jg2kAiBL77W247lOAzTlSoB11uRirScoxoNXvKnqGlEj2tpmoOXZWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/GWbFe1";
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A5D606A334
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 03:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A5D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/GWbFe1
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921df18a675so2877996d6.1
        for <nova-gpu@lists.linux.dev>; Thu, 03 Dec 2026 19:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356121; x=1796960921; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DIimMg0D4x49oVslfs0fxTX6L2UwEJWWVYdGF90ZKRE=;
        b=X/GWbFe1ccffgxiQvv0Ksn6pZpAK7amD4K+w/l1gbDIfObgvV/uvVVBki4kDUrOE1H
         54nl2EYJDdjaKG8x1JIwYO7hJn+pwHFbtEsRQYooLPHkxvWyIeyZhBbSA9v6Rc1D2TDG
         weudZMIfdc/OgCb5ixl+IuKIg6dZZ970eiCKgtet/VCgi3q8/GjHF1axwA+QbWHKvyz8
         TntMibf1UuxEGdmWxnp9o+H7nFr991A482WFA5bZDKMiZx7xBtKIF969HOMjXQhFqml+
         oWMKHYuBS6kp/Ql/W781EOechQ91LDS5wLR8/RX+Kw0y6GcCPTYjmgSo2jntEyGcoX55
         6Nog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356121; x=1796960921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DIimMg0D4x49oVslfs0fxTX6L2UwEJWWVYdGF90ZKRE=;
        b=HrwBa1VmtFx8rHY9PEFk19TUGX6npXFE5d3T8c5Ps6fF2aLCPhq24NDO2nT3/BokaR
         oQmmFIrUNRcoXflCypzNN0QVxBwqA/d7DMtQs1L5uVNJvGc10Haa1XiCIskxFEm5n0TT
         q5gPOcF85YIw7uMxrqh5Yj6/2Uvnn+s9czMr8CnNd0XBlBHoVYiO5a8dFnPidtgjRb5Q
         20nFdPQ88mFzh6G5/7edXocHPKcn6Szh9hThCdq2Tidij5RT+GN3ojpB7IamAQ48eCA6
         L6VjqK1m2KtvNAtxmHZQwQk3nO1z2ctWVlak3NDCxgGo8xjdqDLjL14Jj3Mdwtlbn/xg
         ZHUA==
X-Forwarded-Encrypted: i=1; AL+hErHCqu9yQCMSf1LLkCNKEFQFDJ+JUEjgNWSRDg5hQq+qdZC9qiQLO+MA/opYkftBghBP0gporcA/0g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+u87OUSM+E/gZk0gvtk398rEg7ee6nLUSaxsBThuC9OLjN+rdT
	+Ny8urlcERyXJTp7NKkkhGLxYVNYP55GCjnOb2f7YgC+vPeXVsOzTjgZ
X-Gm-Gg: AZFdTZc6Lyxdnpt47pWj4v20P1NE8pOlVtemNFa8Y4eFDIxBpJkAdx+HcR39vQJtVHO
	veN2fwyd4OedP/ATF2pWtvawD/XCmMoi2Y6oWhA9zSC+pzVAY/q/hYqOC3GyKMHEq0MsauqDuAN
	YCSFRPgwZuwU7YdizYcK1Pu3z3jSxgL9r11fIfG+0GFIlhJ8RvO1abUYfPzKXx2gdPDYCfsm30e
	sHmT1cqAEqv8qhuoYWS5n8UGMRgPu99iG8/06K71SM1SgiK9gfM/EdSr+OcMQBVDIxMIf+S5sF+
	GoYo+noPvLRnBDwBkBk/eUozNeHjX8o7SeEzpslGuCdFtihz8QUqu6ATd9EA2tiK2SEtOaNHOz4
	NeXTmDJ+MNlRhpFfNV85RbC4aNe81qnuL1Q61lXXeGnA2l/UCUMRk/OxLBxQ7GWKSlCLMVckZhe
	frpMGRSXECx033gi9PXz6ahsu0YoObWmKTA1JDlZTr7V3fS05ne6vQabOhcd50J1xHribmdRAjm
	ALRcgnzJIYmNM2MLVgAQe1aX4K/vk0qC0zIF/nbujx2Xd6RLqs1LNH0TABeY6cE6IEmlVgRfUcH
	tD/DfwPbXVsqRnDLnrL9+66ncY1AF6GJ/wkHecRimzG92B4ccWjPRxiH6F8P0CAZQR9LwWKE/Y/
	7mbm8v4VgLXVzoWus308/pxxT5mP7Nhc2Pk9zpHsKJJLNJw==
X-Received: by 2002:a05:6214:3d9b:b0:921:3a0b:673f with SMTP id 6a1803df08f44-921e23b0874mr11363916d6.7.1796356120719;
        Thu, 03 Dec 2026 19:48:40 -0800 (PST)
Received: from ArchDesktop.local (w-md-584f3aa9d2-143172-1.tingfiber.com. [64.98.249.166])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627a5sm12766766d6.10.2026.12.03.19.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:48:40 -0800 (PST)
From: Boming Kong <michaelkongboming@gmail.com>
To: rust-for-linux@vger.kernel.org
Cc: ojeda@kernel.org,
	acourbot@nvidia.com,
	gary@garyguo.net,
	Boming Kong <michaelkongboming@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Yury Norov <yury.norov@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jens Axboe <axboe@kernel.dk>,
	nova-gpu@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2] rust: bitfield: implement compile-time bitfield! overlap check
Date: Thu,  3 Dec 2026 22:48:27 -0500
Message-ID: <20261204034830.117532-1-michaelkongboming@gmail.com>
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

This commit implemented compile-time bitfield! overlapping check to avoid
unintended overlaps between fields within a bitfield! and cause subtle
driver bug.

This commit also introduce per-field #[allow_overlap] for user to
opt-out overlap checks.

Updated nova-core's MMU ver2.rs PDE and PTE definition to adapt this new
function.

As register! builds upon bitfield!, it inherits overlap checking without
requiring changes to it's own implementation

Previous discussion: https://lore.kernel.org/rust-for-linux/20261130081359.158313-1-michaelkongboming@gmail.com/

Signed-off-by: Boming Kong <michaelkongboming@gmail.com>
---

Changes in v2:
- Enable overlap checking by default.
- Introduce per-field #[allow_overlap]
- Update affected nova-core mmu v2 definitions and existing tests.
- Drop the separate register! patch, as register! now inherits
  overlap checking from bitfield!.

Note: overlapping fields without #[allow_overlap] would fail to compile
as intended, but KUnit cannot reveal this case so I verified it
manually. Is this acceptable or are there any preferred ways to test
this scenario?

 drivers/gpu/nova-core/mm/pagetable/ver2.rs |  2 ++
 rust/kernel/bitfield.rs                    | 38 ++++++++++++++++++++--
 2 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/pagetable/ver2.rs b/drivers/gpu/nova-core/mm/pagetable/ver2.rs
index d7169a0fcf..59f6f40c88 100644
--- a/drivers/gpu/nova-core/mm/pagetable/ver2.rs
+++ b/drivers/gpu/nova-core/mm/pagetable/ver2.rs
@@ -109,6 +109,7 @@ pub(in crate::mm) struct Pte(u64) {
         /// Atomic operations disabled.
         7:7     atomic_disable;
         /// Frame number for system memory.
+        #[allow_overlap]
         53:8    frame_number_sys => Pfn;
         /// Frame number for video memory.
         32:8    frame_number_vid => Pfn;
@@ -171,6 +172,7 @@ pub(in crate::mm) struct Pde(u64) {
         /// Disable Address Translation Services.
         5:5     no_ats;
         /// Table frame number for system memory.
+        #[allow_overlap]
         53:8    table_frame_sys => Pfn;
         /// Table frame number for video memory.
         32:8    table_frame_vid => Pfn;
diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
index 8d7d781753..fe67cfe9a4 100644
--- a/rust/kernel/bitfield.rs
+++ b/rust/kernel/bitfield.rs
@@ -359,7 +359,7 @@ unsafe impl $crate::mem::AsReprMut for $name {}
     // Definitions requiring knowledge of individual fields: private and public field accessors,
     // and `Debug` implementation.
     (@fields $vis:vis $name:ident $storage:ty {
-        $($(#[doc = $doc:expr])* $hi:literal:$lo:literal $field:ident
+        $($(#[$attr:ident $(= $doc:expr)?])* $hi:literal:$lo:literal $field:ident
             $(?=> $try_into_type:ty)?
             $(=> $into_type:ty)?
         ;
@@ -371,7 +371,7 @@ impl $name {
         $(
         $crate::bitfield!(@private_field_accessors $vis $name $storage : $hi:$lo $field);
         $crate::bitfield!(
-            @public_field_accessors $(#[doc = $doc])* $vis $name $storage : $hi:$lo $field
+            @public_field_accessors $($(#[doc = $doc])?)* $vis $name $storage : $hi:$lo $field
             $(?=> $try_into_type)?
             $(=> $into_type)?
         );
@@ -379,6 +379,9 @@ impl $name {
         }
 
         $crate::bitfield!(@debug $name { $($field;)* });
+        $crate::bitfield!(@lohi_chk $name $storage {
+            $($(#[$attr $(= $doc)?])* $field;)*
+        });
     };
 
     // Private field accessors working with the exact `Bounded` type for the field.
@@ -540,6 +543,35 @@ const fn [<__with_ $field>](
         );
     };
 
+    (@allow_overlap doc = $doc:expr) => { false };
+    (@allow_overlap allow_overlap) => { true };
+
+    (@lohi_chk $name:ident $storage:ty {
+        $($(#[$attr:ident $(= $doc:expr)?])* $field:ident;)*
+    }) => {
+        ::kernel::macros::paste!(
+        const _: () = {
+            let masks: &[$storage] = &[
+                $(if false $(|| $crate::bitfield!(@allow_overlap $attr $(= $doc)?))* {
+                    0
+                } else {
+                    $name::[<$field:upper _MASK>]
+                }),*
+            ];
+            let err_msg: &[&str] = &[
+                $(concat!(stringify!($field), " overlaps a previous field")),*
+            ];
+            let mut used: $storage = 0;
+            let mut i = 0;
+            while i < masks.len() {
+                ::core::assert!(used & masks[i] == 0, "{}", err_msg[i]);
+                used |= masks[i];
+                i += 1;
+            }
+        };
+        );
+    };
+
     // `Debug` implementation.
     (@debug $name:ident { $($field:ident;)* }) => {
         impl ::kernel::fmt::Debug for $name {
@@ -637,6 +669,7 @@ struct TestU64(u64) {
         struct TestU16(u16) {
             15:8      field_15_8;
             7:4       field_7_4; // Partial overlap with `field_5_4`.
+            #[allow_overlap]
             5:4       field_5_4 => Priority;
             3:1       field_3_1;
             0:0       field_0;
@@ -645,6 +678,7 @@ struct TestU16(u16) {
 
     bitfield! {
         struct TestU8(u8) {
+            #[allow_overlap]
             7:0       field_7_0; // Full byte overlap.
             7:4       field_7_4;
             3:2       field_3_2;
-- 
2.56.1

