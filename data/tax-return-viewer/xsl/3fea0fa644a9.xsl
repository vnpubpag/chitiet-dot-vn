<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_01_CNKD_NCCNN_TMDT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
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
			</table>
			<br/>
			<!--<table class="ttinnnt_table">-->
			<table class="ttinnnt_table" width="100%" border="0" cellpadding="0" cellspacing="0" style="width:1100px;">
				<tr>
					<td colspan="3">
					<!--<td colspan="1"> bỏ colspan để hệ thống tự căn chỉnh-->
						<b>[04]</b> Tên của tổ chức quản lý nền tảng thương mại điện tử: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				
				
				<tr>
					<td colspan="3">
						<b>[05]</b> Mã số thuế khấu trừ, nộp thay: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[06]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế, tổ chức được ủy quyền (nếu có): 
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07]</b> Mã số thuế: 
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08] </b> Hợp đồng cung cấp dịch vụ dịch vụ làm thủ tục về thuế: Số       Ngày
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
							<b>[06]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế, tổ chức được ủy quyền (nếu có)): 
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07]</b> Mã số thuế: 
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08] </b> Hợp đồng cung cấp dịch vụ dịch vụ làm thủ tục về thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				
				
			</table>
		</div>		
	</xsl:template>
 <xsl:template name="tkhaiFooter_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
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
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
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
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/ <br/>Ký điện tử/ Xác nhận điện tử)</i>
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
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30/6/2026 của Bộ trưởng Bộ Tài chính)'"/>
		 <xsl:call-template name="tkhaiHeader_01_CNKD_NCCNN_TMDT">
		<xsl:with-param name="mauTKhai" select="'01/CNKD-NCCNN-TMĐT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<!--<xsl:with-param name="ghuchuTK"   select="'(Áp dụng cho cá nhân kinh doanh nộp thuế theo phương pháp khoán và cá nhân kinh doanh nộp thuế theo từng lần phát sinh )'"/>-->
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            <div class="align-l"><i/></div>
                     <div class="align-r">Đơn vị tính: <xsl:value-of select="$tkchinh/KKThueGTGT_TNCN/ten_loaitien"/>
		</div>
							<br/>
							
							
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c " rowspan="2"><b>Nội dung</b></td>
							<td class="align-c" rowspan="2"><b>Mã chỉ tiêu</b></td>
							<td class="align-c" rowspan="2"><b>Doanh thu</b></td>
							<td class="align-c" colspan="3"><b>Số thuế đã khấu trừ</b></td>	
						</tr>
						<tr>
								<td class="align-c"><b>Thuế GTGT</b></td>
								<td class="align-c"><b>Thuế TNDN/TNCN</b></td>
								<td class="align-c"><b>Tổng cộng</b></td>		
						</tr>
						<tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(5)</td>
								<td class="align-c">(6)</td>
								<td class="align-c">(7) = (5) + (6)</td>
						</tr>
						
						<tr>
							<td class="align-c"><b>I</b></td>
							<td><b>Nhà cung cấp nước ngoài</b></td>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
						</tr>
						<tr>
							<td class="align-c">1</td>
							<td>Cung cấp hàng hóa </td>
							<td class="align-c"><b>[09]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuNCCNN/ct09)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGTNCCNN/ct09)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCNNCCNN/ct09)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongSoThueDaKhauTruNCCNN/ct09)"/></td>
						</tr>
						<tr>
							<td class="align-c">2</td>
							<td>Cung cấp dịch vụ</td>
							<td class="align-c"><b>[10]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuNCCNN/ct10)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGTNCCNN/ct10)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCNNCCNN/ct10)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongSoThueDaKhauTruNCCNN/ct10)"/></td>
						</tr>
						<tr>
							<td class="align-c">3</td>
							<td>Dịch vụ có gắn với hàng hóa</td>
							<td class="align-c"><b>[11]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuNCCNN/ct11)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGTNCCNN/ct11)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCNNCCNN/ct11)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongSoThueDaKhauTruNCCNN/ct11)"/></td>
						</tr>
						<tr>
							<td class="align-c">4</td>
							<td>Không xác định được hàng hóa hoặc dịch vụ hoặc loại dịch vụ</td>
							<td class="align-c"><b>[12]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuNCCNN/ct12)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGTNCCNN/ct12)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCNNCCNN/ct12)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongSoThueDaKhauTruNCCNN/ct12)"/></td>
						</tr>
						<tr>
							<td class="align-c"/>
							<td class="align-c"><b>Tổng cộng (Mục I):</b></td>
							<td class="align-c"><b/></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongCongNCCNN/ct13_1)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongCongNCCNN/ct13)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongCongNCCNN/ct14)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongCongNCCNN/ct15)"/></b></td>
						</tr>
						
						<tr>
							<td class="align-c"><b>II</b></td>
							<td><b>Hộ, cá nhân</b></td>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
						</tr>
						<tr>
							<td class="align-c">1</td>
							<td>Cung cấp hàng hóa </td>
							<td class="align-c"><b>[16]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuHKD/ct16)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGTHKD/ct16)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCNHKD/ct16)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongSoThueDaKhauTruHKD/ct16)"/></td>
						</tr>
						<tr>
							<td class="align-c">2</td>
							<td>Cung cấp dịch vụ</td>
							<td class="align-c"><b>[17]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuHKD/ct17)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGTHKD/ct17)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCNHKD/ct17)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongSoThueDaKhauTruHKD/ct17)"/></td>
						</tr>
						<tr>
							<td class="align-c">3</td>
							<td>Dịch vụ có gắn với hàng hóa</td>
							<td class="align-c"><b>[18]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuHKD/ct18)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGTHKD/ct18)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCNHKD/ct18)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongSoThueDaKhauTruHKD/ct18)"/></td>
						</tr>
						<tr>
							<td class="align-c">4</td>
							<td>Không xác định được hàng hóa hoặc dịch vụ hoặc loại dịch vụ</td>
							<td class="align-c"><b>[19]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/DoanhThuHKD/ct19)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueGTGTHKD/ct19)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/SoThueTNCNHKD/ct19)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongSoThueDaKhauTruHKD/ct19)"/></td>
						</tr>
						<tr>
							<td class="align-c"/>
							<td class="align-c"><b>Tổng cộng (Mục II):</b></td>
							<td class="align-c"><b/></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongCongHKD/ct20_1)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongCongHKD/ct20)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongCongHKD/ct20)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKThueGTGT_TNCN/TongCongHKD/ct20)"/></b></td>
						</tr>
					</table>
					<br/>
				<!--<div> <b>Xác định nghĩa vụ thuế TNCN phải nộp:</b> </div>	<br/>
							<div  class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>	
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Chỉ tiêu</b></td>
							<td class="align-c"><b>Mã Chỉ tiêu</b></td>
							<td class="align-c"><b>Số tiền</b></td>
						</tr>
						<tr>
							<td class="align-c">1</td>
							<td>Doanh thu tính thuế TNCN do kinh doanh trong khu kinh tế</td>
							<td class="align-c"><b>[35]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/XDinhNVuThue/ct35)"/></td>
						</tr>
						<tr>
							<td class="align-c">2</td>
							<td>Số thuế TNCN được giảm trong khu kinh tế</td>
							<td class="align-c"><b>[36]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/XDinhNVuThue/ct36)"/></td> 
						</tr>
						<tr>
							<td class="align-c">3</td>
							<td>Số thuế TNCN phải nộp [37]=[34d]-[36]</td>
							<td class="align-c"><b>[37]</b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/XDinhNVuThue/ct37)"/></td>
						</tr>
					</table>
					<br/>-->
					
			
		<xsl:call-template name="tkhaiFooter_TT89"/>
		</div>	
		</div>
		
					</xsl:template>	

</xsl:stylesheet>