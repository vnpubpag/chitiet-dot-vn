<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc">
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
	</xsl:template><xsl:template name="tkhaiHeader_01_TSMH">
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
						<b>[01] Kỳ tính thuế: </b>
						<xsl:if test="$kieuKy='M'"> 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>
							
					</td>	
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tên của tổ chức: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
				<tr>
					<td colspan="3">
						<b>[06] Địa chỉ: </b>
							<xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[07] Xã/phường/đặc khu: </b>
							<xsl:value-of select="$ttkthue/NNT/tenXaNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[08] Tỉnh/Thành phố: </b>
							<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[09] Điện thoại: </b>
							<xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[10] Email: </b>
							<xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[11] Tên đại lý thuế (nếu có): </b>
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[12] </b> Mã số thuế:
								<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[13] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>

				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[11] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[12] Mã số thuế: </b>
						</td>
					</tr>
					<tr>
						<td>
							<b>[13] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td colspan="2"> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_TSMH">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.
</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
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
		<!-- <tr>
	                <td><i><b><u>Ghi chú:</u></b> Tờ khai này áp dụng đối với doanh nghiệp bảo hiểm trả phí tích lũy bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác theo quy định tại Thông tư này. Đối với doanh nghiệp xổ số, bảo hiểm, bán hàng đa cấp trả tiền hoa hồng cho cá nhân trực tiếp ký hợp đồng làm đại lý bán đúng giá theo quy định tại Thông tư hướng dẫn thuế giá trị gia tăng, thuế thu nhập cá nhân và quản lý thuế đối với hộ kinh doanh, cá nhân kinh doanh</i></td>
					
				</tr> -->
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 41/2026/TT-BTC ngày 06 tháng 4 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01_TSMH">
		<xsl:with-param name="mauTKhai" select="'01/TSMH'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Mã chỉ tiêu</b></td>
						<td class="align-c"><b>Số phát sinh</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>I</b></td>
						<td colspan="2"><b>Giá chuyển nhượng tài sản mã hóa của cá nhân</b></td>
						<td class="align-c"><b/></td>
					</tr>
					<tr>
						<td class="align-c"><b>1</b></td>
						<td colspan="2"><b>Giá chuyển nhượng tài sản mã hóa của cá nhân cư trú</b></td>
						<td class="align-c"><b/></td>
					</tr>
					<tr>
						<td class="align-c">1.1</td>
						<td>Tổng số cá nhân cư trú có giao dịch chuyển nhượng tài sản mã hóa</td>
						<td class="align-c"><b>[14]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/Canhancutru/ct14)"/> </td>
						
					</tr>
					<tr>
						<td class="align-c">1.2</td>
						<td>Tổng giá chuyển nhượng tài sản mã hóa</td>
						<td class="align-c"><b>[15]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/Canhancutru/ct15)"/> </td>
						
					</tr>
					<tr>
						<td class="align-c">1.3</td>
						<td>Tổng số thuế TNCN đã khấu trừ</td>
						<td class="align-c"><b>[16]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/Canhancutru/ct16)"/> </td>
						
					</tr>
					
					<tr>
						<td class="align-c"><b>2</b></td>
						<td colspan="2"><b>Giá chuyển nhượng tài sản mã hóa của cá nhân không cư trú</b></td>
						<td class="align-c"><b/></td>
					</tr>
					<tr>
						<td class="align-c">2.1</td>
						<td>Tổng số cá nhân không cư trú có giao dịch chuyển nhượng tài sản mã hóa</td>
						<td class="align-c"><b>[17]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/Canhankhongcutru/ct17)"/> </td>
						
					</tr>
					<tr>
						<td class="align-c">2.2</td>
						<td>Tổng giá chuyển nhượng tài sản mã hóa</td>
						<td class="align-c"><b>[18]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/Canhankhongcutru/ct18)"/> </td>
						
					</tr>
					<tr>
						<td class="align-c">2.3</td>
						<td>Tổng số thuế TNCN đã khấu trừ</td>
						<td class="align-c"><b>[19]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/Canhankhongcutru/ct19)"/> </td>
					</tr>
					
					<tr>
						<td class="align-c"><b>II</b></td>
						<td colspan="2"><b>Doanh thu từ chuyển nhượng tài sản mã hóa của tổ chức nước ngoài</b></td>
						<td class="align-c"><b/></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Tổng số tổ chức nước ngoài có giao dịch chuyển nhượng tài sản mã hóa</td>
						<td class="align-c"><b>[20]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/Tochuc/ct20)"/> </td>
						
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Tổng doanh thu chuyển nhượng tài sản mã hóa</td>
						<td class="align-c"><b>[21]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/Tochuc/ct21)"/> </td>
						
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Tổng số thuế TNDN đã khấu trừ</td>
						<td class="align-c"><b>[22]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/Tochuc/ct22)"/> </td>
						
					</tr>
					
				</table>
		</div>	
		</div>
		<xsl:call-template name="tkhaiFooter_01_TSMH"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>

	</xsl:template>		
</xsl:stylesheet>