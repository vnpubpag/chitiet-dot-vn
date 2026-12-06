<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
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
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01_DS_TK">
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
			</table>
			<table class="ttinnnt_table" width="100%">
				<br/>
				<tr>
					<td colspan="3">
						<b>1. Tên ngân hàng thương mại: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>2. Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>3. Địa chỉ: </b>  <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b/> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<tr/>
					<td>
						<b/> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<xsl:template name="tkhaiFooter_01_DS_TK">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	
	<div class="footer_div">
		<table>
			<tr>
				<td colspan="1" width="40%"/>
				<td width="100%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="40%" class="align-c">
					<b>Chữ ký số của Ngân hàng</b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (Nếu có)</i>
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo công văn số 1912/TCT-KK ngày 02/06/2021 của Tổng cục Thuế'"/>
		<xsl:call-template name="tkhaiHeader_01_DS_TK">
			<xsl:with-param name="mauTKhai" select="'01/DS-TK'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			</xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<table>
					<tr>
						<td colspan="3">
							<b>4. Ngày gửi: </b><xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'dd/mm/yyyy')"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>5.   Kỳ gửi: </b><xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy= 'LD'"> Lần đầu từ ngày 
							<xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/> đến ngày 
							<xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>
							</xsl:if>
							
						    <xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy= 'DK'">Định kỳ 
							tháng <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/></xsl:if>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>6. Lần gửi: </b><xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td colspan="3">
							Ngân hàng <!-- <xsl:value-of select="$ttkthue/NNT/tenNNT"/>  -->cung cấp danh sách số hiệu tài khoản thanh toán của khách hàng là người nộp thuế, cụ thể như sau:
						</td>
					</tr>
					<!-- <tr>
						<td colspan="3">
							<b>Mã ngân hàng </b><xsl:value-of select="$tkchinh/NOIDUNG_DANHSACH_HDR/MA_NH"/>
						</td>
					</tr> -->
				</table>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Mã số thuế</b></td>
						<td class="align-c"><b>Loại giấy tờ</b></td>
						<td class="align-c"><b>Số giấy tờ</b></td>
						<td class="align-c"><b>Tên chủ tài khoản</b></td>
						<td class="align-c"><b>Số hiệu tài khoản</b></td>
						<td class="align-c"><b>Ngày mở tài khoản</b></td>
						<td class="align-c"><b>Ngày đóng tài khoản</b></td>
						<td class="align-c"><b>Loại khách hàng</b></td>
					</tr>
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
						<td class="align-c">(5)</td>
						<td class="align-c">(6)</td>
						<td class="align-c">(7)</td>
						<td class="align-c">(8)</td>
						<td class="align-c">(9)</td>
					</tr>
					<xsl:for-each select="$tkchinh/NOIDUNG_DANHSACH_CTIET/ROW_CTIET">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-l"><xsl:value-of select="MST"/></td>
							<td class="align-c">
							<xsl:if test="TTIN_GIAYTO/GIAYTO/LOAI_GIAYTO= '1'">Mã số doanh nghiệp</xsl:if>
							<xsl:if test="TTIN_GIAYTO/GIAYTO/LOAI_GIAYTO= '2'">Số của giấy tờ chứng minh  việc tổ chức được thành lập theo quy định của pháp luật </xsl:if>
							<xsl:if test="TTIN_GIAYTO/GIAYTO/LOAI_GIAYTO= '3'">Số CMT</xsl:if>
							<xsl:if test="TTIN_GIAYTO/GIAYTO/LOAI_GIAYTO= '4'">Số thẻ căn cước</xsl:if>
							<xsl:if test="TTIN_GIAYTO/GIAYTO/LOAI_GIAYTO= '5'">Số hộ chiếu </xsl:if>
							</td>
							<td class="align-c"><xsl:value-of select="TTIN_GIAYTO/GIAYTO/SO_GIAYTO"/></td>
							<td class="align-l"><xsl:value-of select="TEN_CHUTK"/></td>
							<td class="align-l"><xsl:value-of select="SOHIEU_TK"/></td>
							<td class="align-l"><xsl:value-of select="NGAY_MO"/></td>
							<td class="align-l"><xsl:value-of select="NGAY_DONG"/></td>
							<!-- <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(NGAY_MO,'dd/mm/yyyy')"/></td>
							<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(NGAY_DONG,'dd/mm/yyyy')"/></td> -->
							<td class="align-l"><xsl:if test="LOAI_KH= '01'">Tổ chức</xsl:if>
							<xsl:if test="LOAI_KH= '02'">Cá nhân</xsl:if></td>
						</tr>
					</xsl:for-each>
				</table>
			</div>
				
		</div>
		<xsl:call-template name="tkhaiFooter_01_DS_TK"/>
			<table style="page-break-inside: avoid;">
				<tr>
					<td>
						<div id="sigDiv"/>
					</td>
				</tr>
			</table>
	</xsl:template>		
</xsl:stylesheet>