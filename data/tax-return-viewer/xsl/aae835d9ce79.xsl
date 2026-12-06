<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01DNHT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
                    <td><b><xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/> </b><br/>Số: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/so"/></td>					
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>
						<i><xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>, ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
            </td>
					<td style="width:15% ; vertical-align: top;" rowSpan="5" align="top">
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
				<br/>
				<tr>
					<td class="tentkhai" colspan="4">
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
					<td class="align-c" colspan="4"> [01] Trường hợp hoàn thuế trước, kiểm tra sau [<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct01_1='true'">x</xsl:if>] <br/>     Trường hợp kiểm tra trước, hoàn thuế sau  [<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct01_2='true'">x</xsl:if>]
						
					</td>
				</tr>
				
			</table>
			<br/>
			<div style="width:90%;text-align:center">Kính gửi: <xsl:value-of select="$tkchinh/Header/tenCoQuanThu"/></div><br/><br/>
			<div><b>I- Thông tin về tổ chức, cá nhân đề nghị hoàn trả: </b></div>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="4">
						<b>[02] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="4">
						<b>[03] Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[04]</b> CMND/Hộ chiếu số:
					</td>
					<td>
						Ngày cấp:
					</td>
					<td>
						Nơi cấp:
					</td>
					<td>
						Quốc tịch: 
					</td>
				</tr>
				<tr>
					<td>
						<b>[05] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<b>[06]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<td colspan="2">
						<b>[07]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[08] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[09] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td colspan="2">
						<b>[10]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="4">
							<br/>
							<b>[11] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="4">
							<b>[12] Mã số thuế: </b>
						</td>
					</tr>
					<tr colspan="4">
						<td>
							<b>[13]</b> Địa chỉ: 
                        </td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[14]</b> Quận/Huyện: 
                        </td>
						<td colspan="2">
							<b>[15] </b>Tỉnh/Thành phố: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[16]</b> Điện thoại: 
                        </td>
						<td>
							<b>[17]</b> Fax: 
                        </td>
						<td colspan="2">
							<b>[18]</b> E-mail: 
                        </td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[19] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td colspan="2"> Ngày: 
                        </td><br/>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="4">
							<br/>
							<b>[11] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="4">
							<b>[12] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr colspan="4">
						<td>
							<b>[13]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[14]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
						</td>
						<td colspan="2">
							<b>[15] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[16]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
						</td>
						<td>
							<b>[17]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
						</td>
						<td colspan="2">
							<b>[18]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[19] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01DNHT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table width="100%">
			<tr>
				<td width="30%">
				<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
					<td colspan="1" width="25%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>

				<td colspan="1" width="45%" align="center">
				<b>NGƯỜI NỘP THUẾ hoặc  <br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				</td>
			</tr>
			<tr>
				
				<td>
					Họ và tên: <br/>
					Chứng chỉ hành nghề số:
				</td>
				
				<td>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
		
					<td class="align-c">
					
				
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
			
				
			</tr>
	
			<tr>
				
				<td/>
				<td/>
				<td class="align-c">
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_01DNHT">
		<xsl:with-param name="mauTKhai" select="'01/ĐNHT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>  
		<xsl:with-param name="ghuchuTK" select="''"/> 
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
		<br/>
		<div><b>Thông tin dự án đầu tư theo mã hồ sơ khai dự án</b></div>
					<table class="tkhai_table">
                            <tr>
							  <td class="align-c"><b>STT</b></td>
							  <td class="align-c"><b>Chỉ tiêu</b></td>
							  <td class="align-c"><b>Giá trị</b></td>
    					    </tr>
    					    <tr>
							   <td class="align-c">1</td>
							   <td class="align-l">Mã hồ sơ khai DAĐT</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/maHoSoKhaiDuAnDauTu"/></td>
							 </tr>  
							<tr>
							   <td class="align-c">2</td>
							   <td class="align-l">Cơ quan thuế quản lý nơi có DAĐT</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/cqtQLyNoiCoDADT/tenCoQuanthue"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">3</td>
							   <td class="align-l">Thông tin dự án đầu tư</td>
							   <td class="align-l"/>
							 </tr>  
							 <tr>
							   <td class="align-c">3.1</td>
							   <td class="align-l">Tên dự án</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDuAnDauTu/tenDuAn"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">3.2</td>
							   <td class="align-l">Địa chỉ thực hiện dự án</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDuAnDauTu/diaChiThucHienDuAn"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">3.3</td>
							   <td class="align-l">Tên chủ dự án đầu tư</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDuAnDauTu/chuDuAnDauTu"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">3.4</td>
							   <td class="align-l">MST chủ dự án đầu tư</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/TTDuAnDauTu/maSoThueDuAnDauTu"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">4</td>
							   <td class="align-l">Văn bản phê duyệt DAĐT</td>
							   <td class="align-l"/>
							 </tr>  
							 <tr>
							   <td class="align-c">4.1</td>
							   <td class="align-l">Số</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/VBPheDuyetDuAnDauTu/so"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">4.2</td>
							   <td class="align-l">Ngày</td>
							   <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/VBPheDuyetDuAnDauTu/ngay,'dd/mm/yyyy')"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">4.3</td>
							   <td class="align-l">Cơ quan ban hành</td>
							   <td class="align-l"><xsl:value-of select="$tkchinh/VBPheDuyetDuAnDauTu/coQuanBanHanhPheDuyetDADT"/></td>
							 </tr>
						   </table>		
	                      	<div> <b>II- Nội dung đề nghị hoàn trả khoản thu ngân sách nhà nước (NSNN):</b> </div>	
						<div><b>1. Thông tin về khoản thu đề nghị hoàn trả: </b></div>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>					
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>Số TT</b></td>
							<td class="align-c"><b>Loại thuế</b></td>
							<td class="align-c"><b>Từ kỳ tính thuế</b></td>
							<td class="align-c"><b> Đến kỳ tính thuế</b></td>
							<td class="align-c"><b>Số tiền thuế nộp thừa (tính đến thời điểm đề nghị hoàn)</b></td>
							<td class="align-c"><b>Số thuế GTGT chưa khấu trừ hết đã đề nghị hoàn trên tờ khai thuế GTGT</b></td>
							<td class="align-c"><b>Số tiền đề nghị hoàn</b></td>
							<td class="align-c"><b>Lý do đề nghị hoàn trả</b></td>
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
							
						</tr>
				<xsl:for-each select="$tkchinh/NoiDungDNHT/TTinDNHT/CTietTTinDNHT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
								<td class="align-l"><xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy = 'Q' ">Q </xsl:if><xsl:value-of select="ct3_TuKy_KyKeKhai"/></td>
								<td class="align-l"><xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy = 'Q' ">Q </xsl:if><xsl:value-of select="ct3_DenKy_KyKeKhai"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
	         					<td class="align-l"><xsl:value-of select="ct7_ten"/></td>
	         				</tr>	
	         		</xsl:for-each>	
							<tr> 
							<td class="align-c" colspan="4"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NoiDungDNHT/TTinDNHT/tongCot4)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NoiDungDNHT/TTinDNHT/tongCot5)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NoiDungDNHT/TTinDNHT/tongCot6)"/></b></td>
							<td/>
							</tr>
			</table><br/>
	<div> <b>2. Hình thức đề nghị hoàn trả:</b> </div>	
						<div><b><i>2.1. Bù trừ cho khoản phải nộp NSNN : </i></b></div>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
			 <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Khoản phải nộp NSNN</b> (loại thuế, khoản phạt)</td>
							<td class="align-c" colspan="3"><b>Cơ quan thu</b></td>
							<td class="align-c" rowspan="2"><b>Thời gian phát sinh khoản phải nộp </b>(Kỳ tính thuế)</td>
							<td class="align-c" colspan="2"><b>Quyết định thu/Tờ khai hải quan</b></td>
							<td class="align-c" colspan="2"><b>Nộp vào tài khoản</b></td>
							<td class="align-c" rowspan="2"><b>Số tiền </b></td>
							</tr>
							<tr>
								<td class="align-c"><b>Cơ quan thuế</b></td>
								<td class="align-c"><b>Cơ quan Hải quan</b></td>
								<td class="align-c"><b>Cơ quan khác</b></td>
								<td class="align-c"><b>Số</b></td>
								<td class="align-c"><b>Ngày</b></td>
								<td class="align-c"><b>Thu NSNN</b></td>
								<td class="align-c"><b>Tạm thu</b></td>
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
                                <td class="align-c">(10)</td>
                                <td class="align-c">(11)</td>
                             </tr>
                                
                              <xsl:for-each select="$tkchinh/NoiDungDNHT/HThucDNHT/BuTruChoKhoanPNop/CTietBuTru">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
								<td class="align-l"><xsl:value-of select="ct3_ten"/></td>
								<td class="align-l"><xsl:value-of select="ct4"/></td>
								<td class="align-l"><xsl:value-of select="ct5"/></td>
								<td class="align-l"><xsl:value-of select="ct6_KyKeKhai"/></td>
	         					<td class="align-l"><xsl:value-of select="ct7"/></td>
	         					<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct8,'dd/mm/yyyy')"/></td>
	         					<td class="align-c"><xsl:if test="ct9='true'">[x]</xsl:if></td>
	         					<td class="align-c"><xsl:if test="ct20='true'">[x]</xsl:if></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
	         					</tr>					
	         				</xsl:for-each>	
							<tr>
							<td class="align-c" colspan="10"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/NoiDungDNHT/HThucDNHT/BuTruChoKhoanPNop/tongCot11)"/></b></td>
							</tr>
					</table> 
			
			
	<xsl:variable name="hoantratructiep" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NoiDungDNHT/HThucDNHT/HoanTraTrucTiep"/>
	<div>Tổng số tiền nộp NSNN ghi bằng chữ: <b><i><xsl:value-of select="ihtkk:DocTienBangChu($tkchinh/NoiDungDNHT/HThucDNHT/BuTruChoKhoanPNop/tongCot11)"/> đồng</i></b></div> 
               
					<div><b><i>2.2. Hoàn trả trực tiếp: </i></b> </div> 
				<div>Số tiền hoàn trả: Bằng số: <b><i><xsl:value-of select="ihtkk:formatNumber($hoantratructiep/soTienHoanTra)"/></i></b>                  Bằng chữ: <b><i><xsl:value-of select="ihtkk:DocTienBangChu($hoantratructiep/soTienHoanTra)"/> đồng </i></b></div> 
				<div>Hình thức hoàn trả: </div> 
				<div>[<xsl:if test="$hoantratructiep/HinhThucHoanTra/chuyenKhoan='true'">x</xsl:if>] Chuyển khoản:  Tài khoản số: <xsl:value-of select="$hoantratructiep/HinhThucHoanTra/taiKhoanSo"/>        Tại Ngân hàng (KBNN): <xsl:value-of select="$hoantratructiep/HinhThucHoanTra/taiNganHang"/> </div>         
			     <div> [<xsl:if test="$hoantratructiep/HinhThucHoanTra/tienMat='true'">x</xsl:if>] Tiền mặt: Nơi nhận tiền hoàn thuế: Kho bạc Nhà nước: <xsl:value-of select="$hoantratructiep/HinhThucHoanTra/noiNhanTien"/></div> 
	
			 

<div><b>III- Tài liệu gửi kèm: </b>(ghi rõ tên tài liệu, bản chính, bản sao)</div>
<table class="tkhai_table">

<xsl:for-each select="$tkchinh/TaiLieuGuiKem/TaiLieu">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td style="width:7%" class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="tenTaiLieu"/></td>
							</tr>
	         				</xsl:for-each>	
</table>

<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter_01DNHT"/>
	<div class="ghichu">
	 <div><b> <i><u>Ghi chú:</u></i></b></div><br/>
	 <div>  <i>- Kỳ thuế: Trường hợp đề nghị hoàn thuế cho nhiều tháng, năm thì ghi rõ từ tháng ... năm ... đến tháng ... năm... có liên quan.</i></div>
	 <div>  <i>- “Lý do đề nghị hoàn trả”: Ghi rõ đề nghị hoàn theo quy định tại Điểm, Khoản, Điều của văn bản quy phạm pháp luật có liên quan.</i></div>
	<div>  <i>- “Quyết định thu/Tờ khai hải quan”: Ghi Quyết định hành chính của cơ quan có thẩm quyền hoặc tờ khai hải quan có nợ thuế chưa nộp NSNN.</i></div>
	<div>  <i>- “Nộp vào tài khoản”: Đánh dấu “V” vào cột tài khoản có liên quan.</i></div>
	<div>  <i>- KBNN: Kho bạc Nhà nước.</i></div>
	<div>  <i>- NSNN: Ngân sách Nhà nước.</i></div>
	<div>  <i>- GTGT: Giá trị gia tăng.</i></div> 	  	 
	</div>
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>
			
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>