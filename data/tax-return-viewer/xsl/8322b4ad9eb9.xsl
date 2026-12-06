<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_CCTT_DLVC">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b/>
						<br/>
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
			
				
			</table>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[01]</b> Tên công ty cung cấp dịch vụ vận chuyển: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[02]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[03]</b> Kỳ kê khai: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[04]</b> Loại tờ khai: Lần đầu  
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[04]</b> Loại tờ khai: Thay thế 
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05]</b> File số: <xsl:value-of select="$tkchinh/KinhGui/File"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[06]</b> Cơ quan thuế: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[07]</b> Tên ứng dụng dịch vụ vận chuyển của công ty: <xsl:value-of select="$tkchinh/KinhGui/TenUDVC"/>
					</td>
				</tr>
			</table>
		</div>
		
	</xsl:template>
     
     
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Công văn số 4205/TCT-DNNCN ngày 14/11/2022 của Tổng cục Thuế'"/>
		<xsl:call-template name="tkhaiHeader_01_CCTT_DLVC">
				<xsl:with-param name="mauTKhai" select="'01/CCTT-DLVC'"/>
				<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
				<xsl:with-param name="ghuchuTK" select="''"/>
		</xsl:call-template>

	<div class="ndungtkhai_div">
		<div class="content">
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
                        <tr>
							  <td class="align-c" rowspan="3"><b>STT</b></td>
							  <td class="align-c" rowspan="3"><b>Mã quản lý khách hàng sử dụng dịch vụ vận chuyển</b></td>      
							  <td class="align-c" rowspan="3"><b>Tên gian hàng</b></td>
							  <td class="align-c" rowspan="3"><b>Tên chủ gian hàng</b></td>
							  <td class="align-c" rowspan="3"><b>Loại khách hàng (Tổ chức/Cá nhân)</b></td>
							  <td class="align-c" rowspan="3"><b>Loại giấy tờ (CMND/ CCCD/ Hộ chiếu/Số giấy chứng nhận ĐKKD)</b></td>
							  <td class="align-c" rowspan="3"><b>Số CMND/ CCCD/ Hộ chiếu/Số giấy chứng nhận ĐKKD)</b></td>
							  <td class="align-c" rowspan="3"><b>MST</b></td>
							  <td class="align-c" rowspan="3"><b>Email liên hệ</b></td>      
							  <td class="align-c" rowspan="3"><b>Số điện thoại liên hệ</b></td>
							  <td class="align-c" colspan="5"><b>Thông tin địa chỉ trụ sở của khách hàng sử dụng dịch vụ vận chuyển</b></td>
							  <td class="align-c" colspan="3"><b>Thông tin tài khoản của khách hàng sử dụng dịch vụ vận chuyển</b></td>
							  <td class="align-c" colspan="4"><b>Thông tin sử dụng dịch vụ vận chuyển</b></td>
						</tr>
						<tr>
							<td class="align-c" rowspan="2"><b>Quốc gia</b></td>
							<td class="align-c" rowspan="2"><b>Tỉnh/thành phố</b></td>
							<td class="align-c" rowspan="2"><b>Quận/huyện</b></td>
							<td class="align-c" rowspan="2"><b>Phường/xã/thị trấn</b></td>
							<td class="align-c" rowspan="2"><b>Số nhà đường, phố</b></td>
							<td class="align-c" rowspan="2"><b>Số tài khoản</b></td>
							<td class="align-c" rowspan="2"><b>Chủ tài khoản</b></td>
							<td class="align-c" rowspan="2"><b>Tên ngân hàng</b></td>
							<td class="align-c" colspan="2"><b>Số lượt sử dụng dịch vụ vận chuyển thành công</b></td>
							<td class="align-c" rowspan="2"><b>Tổng giá trị  đơn vị vận chuyển đã thu tiền hộ (COD)</b></td>
							<td class="align-c" rowspan="2"><b>Tổng phí dịch vụ vận chuyển thu được của khách hàng sử dụng dịch vụ vận chuyển</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Sử dụng dịch vụ vận chuyển  kèm thu tiền hộ (COD)</b></td>
							<td class="align-c"><b>Sử dụng dịch vụ vận chuyển  không kèm thu tiền hộ</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
							<td class="align-c"><b>(9)</b></td>
							<td class="align-c"><b>(10)</b></td>
							<td class="align-c"><b>(11)</b></td>
							<td class="align-c"><b>(12)</b></td>
							<td class="align-c"><b>(13)</b></td>
							<td class="align-c"><b>(14)</b></td>
							<td class="align-c"><b>(15)</b></td>
							<td class="align-c"><b>(16)</b></td>
							<td class="align-c"><b>(17)</b></td>
							<td class="align-c"><b>(18)</b></td>
							<td class="align-c"><b>(19)</b></td>
							<td class="align-c"><b>(20)</b></td>
							<td class="align-c"><b>(21)</b></td>
							<td class="align-c"><b>(22)</b></td>
						</tr>
				        <xsl:for-each select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/CTieuChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-c"><xsl:value-of select="CT02"/></td>
								<td class="align-c"><xsl:value-of select="CT03"/></td>
								<td class="align-l"><xsl:value-of select="CT04"/></td>
								<td class="align-l"><xsl:value-of select="CT05_ten"/></td>
								<td class="align-l"><xsl:value-of select="CT06_ten"/></td>
								<td class="align-c"><xsl:value-of select="CT07"/></td>
								<td class="align-c"><xsl:value-of select="CT08"/></td>
								<td class="align-l"><xsl:value-of select="CT09"/></td>
								<td class="align-l"><xsl:value-of select="CT10"/></td>
								<td class="align-l"><xsl:value-of select="CT11"/></td>
								<td class="align-c"><xsl:value-of select="CT12"/></td>
								<td class="align-c"><xsl:value-of select="CT13"/></td>
								<td class="align-l"><xsl:value-of select="CT14"/></td>
								<td class="align-l"><xsl:value-of select="CT15"/></td>
								<td class="align-l"><xsl:value-of select="CT16"/></td>
								<td class="align-l"><xsl:value-of select="CT17"/></td>
								<td class="align-l"><xsl:value-of select="CT18"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(CT19)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(CT20)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(CT21)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(CT22)"/></td>
							</tr>
						</xsl:for-each>		
			</table>	
		</div>
	</div>
<!-- 		<table style="page-break-inside: avoid;width:100%" >
			<tr>
				<td>		  
					<xsl:call-template name="tkhaiFooter_01_CCTT_DLVC"/>
					<div id="sigDiv" data-ix-endtag="1"/>
				</td>
			</tr>
		</table>	 -->	


	</xsl:template>		
</xsl:stylesheet>