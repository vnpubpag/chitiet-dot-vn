<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguPhuLuc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="tenPL_"/>
		<xsl:param name="ghiChuPL_"/>
		<tr>
			<td class="align-c" colspan="3" style="width:80%">
				<b>PHỤ LỤC</b>
			</td>
			<td style="width:15%" rowSpan="2">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>(<i>
							<xsl:value-of select="$moTaBieuMau_"/>
						</i>)
                    </div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="bketitle" colspan="3">
				<b>
					<xsl:value-of select="$tenPL_"/>
				</b>
			</td>
		</tr>
		<tr>
			<td class="align-c" colspan="3">
				<i>
					<xsl:value-of select="$ghiChuPL_"/>
				</i>
			</td>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_pluc_01_1_CNKD_TMDT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguPhuLuc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="tenPL_" select="$tenPL"/>
					<xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='M'">
							<b>[01]</b> Kỳ tính thuế: <b/> <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>    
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
				<tr>
					<td colspan="3">
						<br/>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<b>[04] Tên của tổ chức quản lý nền tảng thương mại điện tử </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l"><b>[05] </b>Mã số thuế khấu trừ, nộp thay: <xsl:value-of select="$ttkthue/NNT/mst"/>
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
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Nghị định số 117-NĐ-CP/2025/NĐ-CP ngày 09 tháng 06 năm 2025 của Chính Phủ'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
			
		<!-- Phụ lục 01-2/BK_HDKD -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT">	
		<xsl:variable name="pl02" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT"/>
			<xsl:call-template name="tkhaiHeader_pluc_01_1_CNKD_TMDT">
		<xsl:with-param name="mauTKhai" select="'01-1/BK-CNKD-TMĐT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT SỐ THUẾ ĐÃ KHẤU TRỪ CỦA HỘ, CÁ NHÂN CÓ HOẠT ĐỘNG KINH DOANH TRÊN NỀN TẢNG THƯƠNG MẠI ĐIỆN TỬ'"/>
		<xsl:with-param name="ghiChuPL" select="''"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
				<br/>
				
					<div class="align-r">Đơn vị tính: <xsl:value-of select="$tkchinh/KKThueGTGT_TNCN/ten_loaitien"/>
		</div>
							<br/>
						<table class="tkhai_table">
							  <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c " rowspan="2"><b>Tên nền tảng thương mại điện tử</b></td>
							<td class="align-c" rowspan="2"><b>Mã quản lý trên nền tảng thương mại điện tử của người bán là hộ, cá nhân </b></td>
							<td class="align-c" rowspan="2"><b>Tên gian hàng/ Tên tài khoản trên nền tảng thương mại điện tử</b></td>
							<td class="align-c" rowspan="2"><b>Tên hộ/ Họ và tên cá nhân </b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế/ Số định danh cá nhân (Số CCCD)/ Số hộ chiếu/Số giấy tờ định danh của hộ, cá nhân </b></td>
							<td class="align-c" rowspan="2"><b>Cá nhân không cư trú</b></td>
							<td class="align-c" rowspan="2"><b>Nhóm ngành nghề</b></td>
							<td class="align-c" rowspan="2"><b>Doanh thu của hộ, cá nhân </b></td>
							<td class="align-c" colspan="3"><b>Số thuế đã khấu trừ</b></td>
							<td class="align-c" rowspan="2"><b>HKD, CNKD thuộc diện giảm thuế TNCN theo NQ43/2026/QH16</b></td>	
						</tr>
						<tr>
								<td class="align-c"><b>Số thuế GTGT </b> <br/></td>
								<td class="align-c"><b>Số thuế TNCN </b><br/></td>
								<td class="align-c"><b>Tổng cộng</b><br/></td>	
						</tr>
						<tr>
								<td class="align-c">(01)<br/></td>
								<td class="align-c">(02)<br/></td>
								<td class="align-c">(03)<br/></td>
								<td class="align-c">(04)<br/></td>
								<td class="align-c">(05)<br/></td>
								<td class="align-c">(06)<br/></td>
								<td class="align-c">(07)<br/></td>
								<td class="align-c">(08)<br/></td>
								<td class="align-c">(09)<br/></td>
								<td class="align-c">(10)<br/></td>
								<td class="align-c">(11)<br/></td>
								<td class="align-c">(12) = (10) +(11)<br/></td>
								<td class="align-c">(13)<br/></td>
						</tr>
							<tr>
								<td class="align-c"><b>I</b></td>
								<td colspan="7"><b>Người Việt Nam</b></td>
							</tr>
						<xsl:for-each select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/BKeCNKD-NguoiVN/CTietCNKD">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct02"/></td>
								<td class="align-c"><xsl:value-of select="ct03"/></td>
								<td class="align-c"><xsl:value-of select="ct04"/></td>
								<td class="align-c"><xsl:value-of select="ct05"/></td>
								<td class="align-c"><xsl:value-of select="ct06"/></td>
								<td class="align-c">
								
								<xsl:if test="ct07='false'">
								                             
									<input type="checkbox"/> 
								</xsl:if>
								<xsl:if test="ct07='0'">
									<input type="checkbox"/> 
								</xsl:if>
								<xsl:if test="ct07='true'">
									<input type="checkbox" checked="true"/>  
								</xsl:if>
								<xsl:if test="ct07='1'">
									<input type="checkbox" checked="true"/>   
								</xsl:if>
								
								</td>
								<td class="align-c"><xsl:value-of select="ct08_ten"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
								<td class="align-c">
										<xsl:if test="ct13='false'"><input type="checkbox"/> </xsl:if>
										<xsl:if test="ct13='0'"><input type="checkbox"/> </xsl:if>
										<xsl:if test="ct13='true'"><input type="checkbox" checked="true"/></xsl:if>
										<xsl:if test="ct13='1'"><input type="checkbox" checked="true"/></xsl:if>
									</td>
	         				</tr>	
	         		</xsl:for-each>	
	         		
					<tr>
						<td class="align-c"><b>II</b></td>
						<td colspan="7"><b>Người nước ngoài</b></td>
					</tr>
						<xsl:for-each select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/BKeCNKD_NguoiNN/CTietCNKD">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct02"/></td>
								<td class="align-c"><xsl:value-of select="ct03"/></td>
								<td class="align-c"><xsl:value-of select="ct04"/></td>
								<td class="align-c"><xsl:value-of select="ct05"/></td>
								<td class="align-c"><xsl:value-of select="ct06"/></td>
								<td class="align-c">
								<xsl:if test="ct07='false'">
									[ ]  
								</xsl:if>
								<xsl:if test="ct07='0'">
									[ ]  
								</xsl:if>
								<xsl:if test="ct07='true'">
									[X]  
								</xsl:if>
								<xsl:if test="ct07='1'">
									[X]  
								</xsl:if>
								</td>
								<td class="align-c"><xsl:value-of select="ct08_ten"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
								<td class="align-c">
										<xsl:if test="ct13='false'"><input type="checkbox"/> </xsl:if>
										<xsl:if test="ct13='0'"><input type="checkbox"/> </xsl:if>
										<xsl:if test="ct13='true'"><input type="checkbox" checked="true"/></xsl:if>
										<xsl:if test="ct13='1'"><input type="checkbox" checked="true"/></xsl:if>
									</td>
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td class="align-c" colspan="8"><b>Tổng cộng cung cấp hàng hóa</b></td>
						
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongHangHoa/ct13)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongHangHoa/ct14)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongHangHoa/ct15)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongHangHoa/ct16)"/></b></td>
						<td/>
					</tr>
					<tr>
						<td class="align-c" colspan="8"><b>Tổng cộng Cung cấp dịch vụ</b></td>
						
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongDichVu/ct13)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongDichVu/ct14)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongDichVu/ct15)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongDichVu/ct16)"/></b></td>
						<td/>
					</tr>
					<tr>
						<td class="align-c" colspan="8"><b>Vận tải, dịch vụ có gắn với hàng hóa</b></td>
						
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongVanTai/ct13)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongVanTai/ct14)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongVanTai/ct15)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongVanTai/ct16)"/></b></td>
						<td/>
					</tr>
					<tr>
						<td class="align-c" colspan="8"><b>Hoạt động kinh doanh khác</b></td>
						
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongKinhDoanhKhac/ct13)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongKinhDoanhKhac/ct14)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongKinhDoanhKhac/ct15)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_1_BK_CNKD_TMDT/TongCongKinhDoanhKhac/ct16)"/></b></td>
						<td/>
					</tr>
	         		
					
				
						</table>
						
						
					<xsl:call-template name="tkhaiFooter"/>
					
	</div>		
			</div>

</xsl:if>
		<!-- Kết thúc PL 01-2/BK-HDKD -->
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</xsl:template>		
</xsl:stylesheet>