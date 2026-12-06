<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01_DK_TDKTT">
	<xsl:param name="mauTKhai"/>
	<xsl:param name="moTaBieuMau"/>
	<xsl:param name="ghuchuTK"/>
	<div class="header_div">
	<table>
	<xsl:call-template name="BieuNguDatNuoc">
	<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
	<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
	<xsl:with-param name="ttkthue_" select="$ttkthue"/>
	<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
	</xsl:call-template>
	<tr>
	<td class="align-c">
							Kính gửi: <xsl:value-of select="$tkchinh/cqt_ten"/>
	</td>
	</tr>				
	</table>
	</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_DK_TDKTT_TT80">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					<br/> <br/>
					
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc   ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_01_DK_TDKTT">
			<xsl:with-param name="mauTKhai" select="'01/ĐK-TĐKTT'"/>
			<xsl:with-param name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
			<xsl:with-param name="ghuchuTK" select="''"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
			<div class="content">
				<table class="ttinnnt_table" width="100%">
				<br/>
				<tr>
					<td colspan="3">
						        Tên người nộp thuế:  <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						        Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						        Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>,
						<xsl:value-of select="$ttkthue/NNT/phuongXa"/>,
						<xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>, 
						<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						        Nghề nghiệp/Lĩnh vực hoạt động/Ngành nghề kinh doanh chính: 
						<xsl:value-of select="$tkchinh/ten_NganhNghe"/>
					</td>
				</tr>
				<tr>
					<td>
						        Hiện nay, cơ sở chúng tôi đang thực hiện khai thuế 
						<xsl:if test="$tkchinh/thue_GTGT= '1'"> Giá trị gia tăng, </xsl:if>
						<xsl:if test="$tkchinh/thue_GTGT= 'true'">Giá trị gia tăng, </xsl:if>
						<xsl:if test="$tkchinh/thue_TNCN= '1'"> Thu nhập cá nhân </xsl:if>
						<xsl:if test="$tkchinh/thue_TNCN= 'true'"> Thu nhập cá nhân </xsl:if>
						 theo kỳ tính thuế Tháng, đủ điều kiện khai thuế theo kỳ tính thuế Quý và lựa chọn khai thuế theo kỳ tính thuế Quý: 
					</td>
				</tr>
				<tr>
					<td>
						        Cơ sở chúng tôi đề nghị được <b>áp dụng kỳ tính thuế
						<xsl:if test="$tkchinh/thue_GTGT= '1'"> Giá trị gia tăng, </xsl:if>
						<xsl:if test="$tkchinh/thue_GTGT= 'true'">Giá trị gia tăng, </xsl:if>
						<xsl:if test="$tkchinh/thue_TNCN= '1'"> Thu nhập cá nhân </xsl:if>
						<xsl:if test="$tkchinh/thue_TNCN= 'true'"> Thu nhập cá nhân </xsl:if>
						 theo Quý kể từ kỳ tính thuế Quý I năm <xsl:value-of select="$tkchinh/nam"/></b>.
					</td>
				</tr>
				<tr>
					<td>
						        Cơ sở chúng tôi xin cam kết thực hiện tính thuế, khai thuế và nộp thuế theo đúng quy định của Luật Quản lý thuế, các văn bản quy phạm pháp luật thuế có liên quan (bao gồm cả các văn bản quy phạm pháp luật sửa đổi, bổ sung cũng như quy định chi tiết) hiện hành.
					</td>
				</tr>
				<tr>
					<td>
						        Nếu vi phạm luật thuế và các chế độ quy định, chúng tôi xin chịu xử lý theo pháp luật./.
					</td>
				</tr>
			</table>
			</div>	
		</div>
		<xsl:call-template name="tkhaiFooter_01_DK_TDKTT_TT80"/>
			<table style="page-break-inside: avoid;">
				<tr>
					<td>
						<div id="sigDiv"/>
					</td>
				</tr>
			</table>
	</xsl:template>		
</xsl:stylesheet>