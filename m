Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796532168;
	b=VJTGBV56+7RkWVyvQv8v9B0A8bgGsL33VCTwdKreBqqEiI6+iW0XXVurvoJ5WigbnAxn
	 X/5DoBrZgEo3nxU+ehFSTQ1dVqTu5tpjFIKwIcEUYVOeeQYs0Szhif/rAgYUQCjnz0sq8
	 loORd4xqFx6lxFfM0YovTN1HHk2xhnOTH0Ozn9ljY8XHNiudE/D57ZfKs/wfdpsA58NtT
	 tGh5oNVg+Rmav8nttLNCyhDZR9WG3+giHmGwkc36x/T0NwdskCvDKVFHLkMvH83Nf2lNm
	 rDWcH1VVo9X/1fA8KSsVfOct5eQBi4CJ5eBJKSK7goZRodkmkbm4AZ4VoOjHwT495QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
	b=f5OgbzjqoX24Uy8oDiyNYqGIzSgM+XDs7LsWVahFIe1bbvtQ749oenOvDL0YMumu0Al2
	 iE7kQ0dVJGsdnWWuxXqIUNd35roOOIEca1Dnks8ShvzN3T2erw5/aHYSOwimtITM2kstP
	 RDTe52/CQFyqxs2X+4c5S/nV09YzVNdLTNg21aN1o5t84fTlwvtswmc/WctDEYgpDctUM
	 eNeBOkF2h73YDMEs+HmVLN46r7Z0I88RwXd4UIN0ZCalmdu2+tGluDYuYuH0VYcJa4Kbv
	 7Y0kZ/Y5S57D5QYpcktSDhPLUQ2jkX6RecAMhLCpyoWLVjPpNk2HE6FsyC1SanwSu2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMKiu6kc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE65606A321
	for <nova-gpu@lists.linux.dev>; Sun,  6 Dec 2026 04:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE65606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMKiu6kc
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4b190cdc9feso1550713b6e.0
        for <nova-gpu@lists.linux.dev>; Sat, 05 Dec 2026 20:42:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796532166; cv=none;
        d=google.com; s=arc-20260327;
        b=IM7jJFlJ9P9Uginelf5Cj4WsDbGzVUL7ALsSlyVdaMzIv7wREs/J3577uHbLJAv8wI
         PzUsaQOYFofT7pX4jz1Xq7Bji14TqXCd4F6JvmTwakq5dSVXPXHH6cEsE0pCeqsyc78A
         3++4z4z24wt2LShTO0lEpxZdWHxzT/VX1mRneucBpj01qVlaBMNnaZvuJDnuRWJJfbJF
         fv1b9ieaDYdC0AO41GP3U0pL/DP6OHh6YTItjn4Z7GCVCWHDHR8+nYl3ZJ3T+DBPDBds
         uzRMX03k1Mk+FakLORIo82BCammWxZlrQP1LsuW80o0r7pcoOgKNZrog9ReqfSaAO25Y
         ofgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
        fh=RwGNFrsIZ6dxIUDCWxPKQ9hoG0DlzoAwMBK+0c1r5Wc=;
        b=AVJeMrutXqdTnPfoaltEb4JStJABhm6F8ATJd98AYEXx6avbDiE2l7rz/IkmmretQ5
         QyCiLfhbNkb65X26UBERA7V+t9JtPEsarf1bmbcITMfD9XhTi7/F0MVUY8HKAJ+Ms8rz
         YFLvTQ672AK7ehyqyJVm8UEHaOAjagO2STqzIqfPKs3ijoosnNUldqTMcTOsaNiXQK9k
         2U+elu/sWNafPKB4wVmxSlGnBvY5kZz8d4vpkBZH2qvyVpDpBrydlqLA7F2tRYyHYVSK
         Y2wEqF3SyJkvahDTN4qFovtozcOBqpLEw6m08cnLCk9XxeACjQKOJcmpWC+JV8LsN/Yt
         4Bzg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532166; x=1797136966; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
        b=sMKiu6kcifySAGXGtrGcQxG1R4HlhuwFRGEPU1doRo+rLtXiZ/QQ4pHU4xLghT4P45
         Eta4p45U9IbWmCbsv7k0XPBd7DuFtBpLmm1wCGYE++7RvDkr9TVSFDZPQZPk7HDw1cIv
         ulWZoQXsWrHss/pX9NLcuMV32pBKhM/pMxEyZA6NTZhUpuoc+uvmnWVaR+WRrtA3DLIt
         81PsQvzgNtLt5pdNxCcVaLigSPO8Twe0QllnYggawFqvo/2G4hkDpqFsQOpNKqtm2tp6
         DRzgSKwdomJcKfU072tCCyq50g4TwCh3tM4FoNzqXZh3ol/SA2E6R+eQ0VJOKUEYTkkD
         zZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532166; x=1797136966;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
        b=wDLQnm+FXpM7NFd+25VE8dR6kslmfL2jvDcE+6YmqIZxmYx7dJThP3KKl58mEPuEXv
         bBeMU+Advb7U48JlMhkvkJqJDt1IeFwGEBzF+o+EWcHAZdJ93yddXHAN9qlzK85jJoQj
         nSWUye4MKvvgVc5JqUieH/Z6iNTekA244XBqZK8H4Sj1pId1275wgMF87WZm0u1jbsBt
         VU9Zpd6V3Dsl+Lc2j4AYYi4yP5rpsS/SsyT5jYxvcfvGokivMdWyFfya1AXfrUw7kPn7
         0gQEKOF30bfj48zbE57no5OC6X670LbPwh8MLg9ckPV/fNRyk09gtP453F+JLzJ1Oc7y
         7pyg==
X-Forwarded-Encrypted: i=1; AL+hErGwJOc5bTFgHbrzpXKzofu6nG0i2DKlxWayTBH7UGXhWfF74FK02AV/ZM7+r25gxvSULhE0nF/3vQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z995e09KSpoksyuU0fB0ZudQcJvOnq1zlRMXYfBge8TFkQsi3UK
	tRgSAJttAu64AJr5MgtUS8zlEiko0fntRqwvSShmBlQY/HLoAVNl1y0bnVh34EKFTr7RO+4cUb6
	wqANI51MU+ehoUq3YA79sxiO9eLAitJ8=
X-Gm-Gg: AZFdTZdiVLP2dMrM+F1qdvKjDNrRe/tX98viXpi8oNXBfCRS0SLRym9SYUB22cNHqkH
	eMFsnyHYidm7IVmKnqjBLZ300DudvUKwlgbsdtyDc+gDvW906ZTTokcY9wExXrhqdePdHasiDZk
	AzHOvv3rV/KpyeBSD5sD9bC2Q3RL8+/+/BEkJjxGPG0Nf+U7hpegmE2KfeVSpzfQXLYg8PkgWIz
	l+DMhwpkUb0XcHHQM/GA0JmNDw2a1tHEbzZivNDKNNJH08AVouL4xIlbql/hgyIIPViRgdS2UzB
	Q3/4XKu2F/grBl1WCx31yDmcLHXRWT9MO8lV6geT4lDaG0WHfSrGdDyoUwbhI6WHQXx4JKtHY1A
	exKyicWTRQIKLqbmjyjKjgeqpiz81nJAxDDvqdlLrYZY1qDIgabV9cHLWVFyZKm+Ksg5nPQXgwC
	/vKbcHmnSlBFDC62s=
X-Received: by 2002:a05:6808:4fe1:b0:572:48fd:bdb7 with SMTP id
 5614622812f47-57f203ec67amr7637519b6e.2.1796532166475; Sat, 05 Dec 2026
 20:42:46 -0800 (PST)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204034830.117532-1-michaelkongboming@gmail.com> <axQVXbwbR-U8aMIp@yury>
In-Reply-To: <axQVXbwbR-U8aMIp@yury>
From: Boming Kong <michaelkongboming@gmail.com>
Date: Sat, 5 Dec 2026 23:42:35 -0500
X-Gm-Features: Aa3M54ph6JcGOc6F5NnHvyb_jAbpg60k_peUokzkJdGQhjIdrE0PW3whyhuURl8
Message-ID: <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
To: Yury Norov <ynorov@nvidia.com>
Cc: rust-for-linux@vger.kernel.org, ojeda@kernel.org, acourbot@nvidia.com, 
	gary@garyguo.net, Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Yury Norov <yury.norov@gmail.com>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jakub Kicinski <kuba@kernel.org>, 
	Alex Deucher <alexander.deucher@amd.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jens Axboe <axboe@kernel.dk>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resend due to html message)
> Unfortunately you ignored my comment in v1. Repeating it here.
>
> This is not overlap, this is embedding, and it should not require any
> annotation. If it's overlapping like
>
>           53:8    table_frame_sys =3D> Pfn;
>           32:0    table_frame_vid =3D> Pfn;
>
> then yes, it may need stricter rules.

Sorry for not addressing your comment from the v1 thread. I agree that
it is more reasonable to exempt embedding from the check, and will do
so in v3.

Regarding the choice between #[overlapping] and the #[overlaps: foo,
bar, baz] syntax you suggested in v1 thread, I'd prefer to keep the
simpler `#[overlapping]` for now. There's no place in the current
kernel tree that has real overlapping fields(the one in
mm/pagetable/ver2.rs is embedding), so I would keep the syntax simple
and extend it when a real need for it appears in future.

I will also add documentation in v3 documenting the difference between
embedding and overlapping.

Alexandre, Gary: please let me know if you disagree with exempting
embedding, otherwise I'll send v3 in a few days.

Regards,
Boming Kong

On Sat, Dec 5, 2026 at 12:59=E2=80=AFPM Yury Norov <ynorov@nvidia.com> wrot=
e:
>
> On Thu, Dec 03, 2026 at 10:48:27PM -0500, Boming Kong wrote:
> > This commit implemented compile-time bitfield! overlapping check to avo=
id
> > unintended overlaps between fields within a bitfield! and cause subtle
> > driver bug.
> >
> > This commit also introduce per-field #[allow_overlap] for user to
> > opt-out overlap checks.
> >
> > Updated nova-core's MMU ver2.rs PDE and PTE definition to adapt this ne=
w
> > function.
> >
> > As register! builds upon bitfield!, it inherits overlap checking withou=
t
> > requiring changes to it's own implementation
> >
> > Previous discussion: https://lore.kernel.org/rust-for-linux/20261130081=
359.158313-1-michaelkongboming@gmail.com/
> >
> > Signed-off-by: Boming Kong <michaelkongboming@gmail.com>
> > ---
> >
> > Changes in v2:
> > - Enable overlap checking by default.
> > - Introduce per-field #[allow_overlap]
> > - Update affected nova-core mmu v2 definitions and existing tests.
> > - Drop the separate register! patch, as register! now inherits
> >   overlap checking from bitfield!.
> >
> > Note: overlapping fields without #[allow_overlap] would fail to compile
> > as intended, but KUnit cannot reveal this case so I verified it
> > manually. Is this acceptable or are there any preferred ways to test
> > this scenario?
> >
> >  drivers/gpu/nova-core/mm/pagetable/ver2.rs |  2 ++
> >  rust/kernel/bitfield.rs                    | 38 ++++++++++++++++++++--
> >  2 files changed, 38 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/nova-core/mm/pagetable/ver2.rs b/drivers/gpu/n=
ova-core/mm/pagetable/ver2.rs
> > index d7169a0fcf..59f6f40c88 100644
> > --- a/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> > +++ b/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> > @@ -109,6 +109,7 @@ pub(in crate::mm) struct Pte(u64) {
> >          /// Atomic operations disabled.
> >          7:7     atomic_disable;
> >          /// Frame number for system memory.
> > +        #[allow_overlap]
> >          53:8    frame_number_sys =3D> Pfn;
> >          /// Frame number for video memory.
> >          32:8    frame_number_vid =3D> Pfn;
> > @@ -171,6 +172,7 @@ pub(in crate::mm) struct Pde(u64) {
> >          /// Disable Address Translation Services.
> >          5:5     no_ats;
> >          /// Table frame number for system memory.
> > +        #[allow_overlap]
> >          53:8    table_frame_sys =3D> Pfn;
> >          /// Table frame number for video memory.
> >          32:8    table_frame_vid =3D> Pfn;
>
> Unfortunately you ignored my comment in v1. Repeating it here.
>
> This is not overlap, this is embedding, and it should not require any
> annotation. If it's overlapping like
>
>            53:8    table_frame_sys =3D> Pfn;
>            32:0    table_frame_vid =3D> Pfn;
>
> then yes, it may need stricter rules.
>
> > diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
> > index 8d7d781753..fe67cfe9a4 100644
> > --- a/rust/kernel/bitfield.rs
> > +++ b/rust/kernel/bitfield.rs
> > @@ -359,7 +359,7 @@ unsafe impl $crate::mem::AsReprMut for $name {}
> >      // Definitions requiring knowledge of individual fields: private a=
nd public field accessors,
> >      // and `Debug` implementation.
> >      (@fields $vis:vis $name:ident $storage:ty {
> > -        $($(#[doc =3D $doc:expr])* $hi:literal:$lo:literal $field:iden=
t
> > +        $($(#[$attr:ident $(=3D $doc:expr)?])* $hi:literal:$lo:literal=
 $field:ident
> >              $(?=3D> $try_into_type:ty)?
> >              $(=3D> $into_type:ty)?
> >          ;
> > @@ -371,7 +371,7 @@ impl $name {
> >          $(
> >          $crate::bitfield!(@private_field_accessors $vis $name $storage=
 : $hi:$lo $field);
> >          $crate::bitfield!(
> > -            @public_field_accessors $(#[doc =3D $doc])* $vis $name $st=
orage : $hi:$lo $field
> > +            @public_field_accessors $($(#[doc =3D $doc])?)* $vis $name=
 $storage : $hi:$lo $field
> >              $(?=3D> $try_into_type)?
> >              $(=3D> $into_type)?
> >          );
> > @@ -379,6 +379,9 @@ impl $name {
> >          }
> >
> >          $crate::bitfield!(@debug $name { $($field;)* });
> > +        $crate::bitfield!(@lohi_chk $name $storage {
> > +            $($(#[$attr $(=3D $doc)?])* $field;)*
> > +        });
> >      };
> >
> >      // Private field accessors working with the exact `Bounded` type f=
or the field.
> > @@ -540,6 +543,35 @@ const fn [<__with_ $field>](
> >          );
> >      };
> >
> > +    (@allow_overlap doc =3D $doc:expr) =3D> { false };
> > +    (@allow_overlap allow_overlap) =3D> { true };
> > +
> > +    (@lohi_chk $name:ident $storage:ty {
> > +        $($(#[$attr:ident $(=3D $doc:expr)?])* $field:ident;)*
> > +    }) =3D> {
> > +        ::kernel::macros::paste!(
> > +        const _: () =3D {
> > +            let masks: &[$storage] =3D &[
> > +                $(if false $(|| $crate::bitfield!(@allow_overlap $attr=
 $(=3D $doc)?))* {
> > +                    0
> > +                } else {
> > +                    $name::[<$field:upper _MASK>]
> > +                }),*
> > +            ];
> > +            let err_msg: &[&str] =3D &[
> > +                $(concat!(stringify!($field), " overlaps a previous fi=
eld")),*
> > +            ];
> > +            let mut used: $storage =3D 0;
> > +            let mut i =3D 0;
> > +            while i < masks.len() {
> > +                ::core::assert!(used & masks[i] =3D=3D 0, "{}", err_ms=
g[i]);
> > +                used |=3D masks[i];
> > +                i +=3D 1;
> > +            }
> > +        };
> > +        );
> > +    };
> > +
> >      // `Debug` implementation.
> >      (@debug $name:ident { $($field:ident;)* }) =3D> {
> >          impl ::kernel::fmt::Debug for $name {
> > @@ -637,6 +669,7 @@ struct TestU64(u64) {
> >          struct TestU16(u16) {
> >              15:8      field_15_8;
> >              7:4       field_7_4; // Partial overlap with `field_5_4`.
> > +            #[allow_overlap]
> >              5:4       field_5_4 =3D> Priority;
> >              3:1       field_3_1;
> >              0:0       field_0;
> > @@ -645,6 +678,7 @@ struct TestU16(u16) {
> >
> >      bitfield! {
> >          struct TestU8(u8) {
> > +            #[allow_overlap]
> >              7:0       field_7_0; // Full byte overlap.
> >              7:4       field_7_4;
> >              3:2       field_3_2;
> > --
> > 2.56.1
