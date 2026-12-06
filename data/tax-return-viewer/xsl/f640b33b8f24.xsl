<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_DS_TNCN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<!--<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template> 
				
			</table> -->
			<table class="ttinnnt_table" width="100%">
				<br/>
				<tr>
				<td class="align-c">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
														
					</td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">
                            <xsl:value-of select="$moTaBieuMau"/>
                            </span>
							</div>
						</div>
					</td>
				
				</tr>
				<tr>
					<td class="align-c"><b>BẢNG KÊ CHI TIẾT SỐ TIỀN NỘP THUẾ CỦA TỔ CHỨC QUẢN LÝ NỀN TẢNG THƯƠNG MẠI ĐIỆN TỬ</b> 
					</td>
				</tr>
					<td class="align-c"><i> (Kèm theo chứng từ nộp NSNN:<br/> Số: </i> <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/soChungTu"/>, <i>số tham chiếu: </i><xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/soThamChieu"/>, <i>ngày </i> <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ngay,'dd/mm/yyyy')"/> <i>) </i> 
					</td>
				<tr>
					<td class="align-c"><b>[01] </b>Ngày lập: <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd/mm/yyyy')"/>
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>[02] </b>Lần gửi thứ:<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[03] Tên của tổ chức quản lý nền tảng thương mại điện tử: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[04] Mã số thuế khấu trừ, nộp thay: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<!--<tr>
					<td>
						<b>3. Địa chỉ: </b>  <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b data-ix-endtag="1"/> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<tr data-ix-endtag="1"/>
					<td>
						<b data-ix-endtag="1"/> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>-->
			</table>
		</div>
	</xsl:template>
	<xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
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
	<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Nghị định số 117-NĐ-CP/2025/NĐ-CP ngày 09 tháng 06 năm 2025 của Chính Phủ)'"/>
		<xsl:call-template name="tkhaiHeader_DS_TNCN">
			<xsl:with-param name="mauTKhai" select="'01/BKNT-TMĐT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			</xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<table>
					<tr>
						<td colspan="3">
							<b>[05] Số tờ khai/Số quyết định/Số thông báo/Mã định danh hồ sơ (ID): </b><xsl:value-of select="$tkchinh/Header/ct5"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[06] Kỳ thuế/Ngày quyết định/Ngày thông báo: </b>
							<xsl:if test="$tkchinh/Header/ct6_kyThue/KyKeKhai != ''"> <xsl:value-of select="$tkchinh/Header/ct6_kyThue/KyKeKhai"/> </xsl:if>
							<xsl:if test="$tkchinh/Header/ct6_ngayQD != ''"> <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct6_ngayQD,'dd/mm/yyyy')"/> </xsl:if>
							<xsl:if test="$tkchinh/Header/ct6_kyThue/ct6_ngayTB != ''"> <xsl:value-of select="        ihtkk:stringDatetime($tkchinh/Header/ct6_ngayTB,'dd/mm/yyyy')"/>
							 </xsl:if>
						</td>
					</tr>
					<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[06] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07] Mã số thuế: </b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td>
					   Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[06] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
					
				</table>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>	
					<table class="tkhai_table">
							  <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c "><b>Mã số thuế/Số định danh cá nhân (Số CCCD)/ Số hộ chiếu/ Số giấy tờ định danh của hộ, cá nhân </b></td>
							<td class="align-c"><b>Tên hộ/ Họ và tên cá nhân </b></td>
							<td class="align-c"><b>Nội dung các khoản nộp NSNN (Tiểu mục)</b></td>
							<td class="align-c"><b>Số tiền nộp NSNN</b></td>
						</tr>
						
						<tr>
								<td class="align-c">(01)<br/></td>
								<td class="align-c">(02)<br/></td>
								<td class="align-c">(03)<br/></td>
								<td class="align-c">(04)<br/></td>
								<td class="align-c">(05)<br/></td>
								
						</tr>
							<tr>
								<td class="align-c"><b>I</b></td>
								<td colspan="7"><b>Tiểu mục 1701 – Thuế GTGT</b></td>
							</tr>
						<xsl:for-each select="$tkchinh/NoiDungDS/TieuMuc1701/CTietTieuMuc1701">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-l"><xsl:value-of select="ct2_MST"/></td>
							<td class="align-l"><xsl:value-of select="ct3_tenNNT"/></td>
							<td class="align-l"><xsl:value-of select="ct4_noiDungKhoanNop"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5_soTienNopNSNN)"/></td>
							
						</tr>
					</xsl:for-each>
	         		
					<tr>
						<td class="align-c"><b>II</b></td>
						<td colspan="7"><b>Tiểu mục 1003 – Thuế TNCN</b></td>
					</tr>
						<xsl:for-each select="$tkchinh/NoiDungDS/TieuMuc1003/CTietTieuMuc1003">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-l"><xsl:value-of select="ct2_MST"/></td>
							<td class="align-l"><xsl:value-of select="ct3_tenNNT"/></td>
							<td class="align-l"><xsl:value-of select="ct4_noiDungKhoanNop"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5_soTienNopNSNN)"/></td>
							
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td class="align-c" colspan="4"><b>Tổng cộng tiểu mục 1701</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCot5_TM1701)"/></b></td>
					</tr>
	                <tr>
						<td class="align-c" colspan="4"><b>Tổng cộng tiểu mục 1003</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCot5_TM1003)"/></b></td>
					</tr>
				<tr>
						<td class="align-c" colspan="4"><b>Tổng cộng</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCot5)"/></b></td>
					</tr>
						</table>
			</div>
				
		</div>
		<xsl:call-template name="tkhaiFooter"/>
			<table style="page-break-inside: avoid;">
				<tr>
					<td>
						<div id="sigDiv"/>
					</td>
				</tr>
			</table>
	</xsl:template>		
</xsl:stylesheet>